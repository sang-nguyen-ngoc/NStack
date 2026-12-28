param([string]$Event)

# This hook only identifies a possible personal association. O01 must establish
# current authority, privacy, exclusion and readiness before relying on it.
$ErrorActionPreference = 'Stop'
$WarningPreference = 'SilentlyContinue'
$ProgressPreference = 'SilentlyContinue'
$PSModuleAutoLoadingPreference = 'None'
Set-StrictMode -Version 2
$clock = [Diagnostics.Stopwatch]::StartNew()
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$comparison = [StringComparison]::OrdinalIgnoreCase

function Check-Time {
    if ($clock.ElapsedMilliseconds -ge 4000) { throw 'Time limit' }
}

function Read-Bounded([IO.Stream]$Stream, [int]$Limit) {
    $bytes = [byte[]]::new($Limit + 1)
    $used = 0
    while ($used -le $Limit) {
        Check-Time
        $count = $Stream.Read($bytes, $used, $bytes.Length - $used)
        if ($count -eq 0) { return $utf8.GetString($bytes, 0, $used) }
        $used += $count
    }
    throw 'Size limit'
}

function Read-LocalText([string]$Path, [int]$Limit, [bool]$Personal) {
    # Check the full chain again at the read boundary. A read handle restricts
    # sharing of this file. It cannot pin its parent directories.
    $null = Assert-LocalPath $Path 259 28
    if ($Personal) {
        Assert-Private ([IO.Directory]::GetAccessControl($ownerPath))
        Assert-Private ([IO.Directory]::GetAccessControl($partition))
        Assert-Private ([IO.File]::GetAccessControl($Path))
    }
    Check-Time
    $stream = [IO.File]::Open($Path, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::Read)
    try {
        $null = Assert-LocalPath $Path 259 28
        if ($Personal) {
            $opened = $stream.GetAccessControl()
            Assert-Private $opened
            $descriptor = $opened.GetSecurityDescriptorSddlForm('Owner,Access')
            if ($descriptor -cne [IO.File]::GetAccessControl($Path).GetSecurityDescriptorSddlForm('Owner,Access')) {
                throw 'Access changed'
            }
        }
        $text = Read-Bounded $stream $Limit
        $null = Assert-LocalPath $Path 259 28
        if ($Personal) {
            Assert-Private ([IO.Directory]::GetAccessControl($ownerPath))
            Assert-Private ([IO.Directory]::GetAccessControl($partition))
            if ($descriptor -cne $stream.GetAccessControl().GetSecurityDescriptorSddlForm('Owner,Access') -or
                $descriptor -cne [IO.File]::GetAccessControl($Path).GetSecurityDescriptorSddlForm('Owner,Access')) {
                throw 'Access changed'
            }
        }
        return $text
    } finally { $stream.Dispose() }
}

# Accept a flat object with scalar values. Reject duplicate keys, comments,
# trailing commas, nested data and escaped property names before conversion.
function Read-Fields([string]$Text) {
    $ws = '[ \r\n\t]*'
    $quoted = '"(?:[^"\\\x00-\x1f]|\\(?:["\\/bfnrt]|u[0-9a-fA-F]{4}))*"'
    $number = '-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[Ee][+-]?[0-9]+)?'
    $field = '\G' + $ws + '"([A-Za-z_][A-Za-z0-9_]{0,63})"' + $ws + ':' + $ws +
        '(' + $quoted + '|' + $number + '|true|false|null)' + $ws + '([,}])'
    $pattern = [regex]::new($field, [Text.RegularExpressions.RegexOptions]::CultureInvariant,
        [TimeSpan]::FromMilliseconds(100))
    $start = [regex]::Match($Text, '\A' + $ws + '\{')
    if (!$start.Success) { throw 'Object required' }
    $offset = $start.Length
    $fields = @{}
    for ($i = 0; $i -lt 32; $i++) {
        Check-Time
        $match = $pattern.Match($Text, $offset)
        if (!$match.Success) { throw 'Invalid field' }
        $key = $match.Groups[1].Value
        if ($fields.ContainsKey($key)) { throw 'Duplicate field' }
        $token = $match.Groups[2].Value
        if ($token.StartsWith('"')) {
            # Only the JSON escape grammar above reaches the decoder.
            # Strict UTF-8 conversion rejects unpaired escaped surrogates.
            $value = [regex]::Unescape($token.Substring(1, $token.Length - 2))
            $null = $utf8.GetByteCount($value)
            $fields[$key] = $value
        } else {
            $fields[$key] = $null
        }
        $offset += $match.Length
        if ($match.Groups[3].Value -eq '}') {
            if ($Text.Substring($offset) -cnotmatch '\A[ \r\n\t]*\z') { throw 'Trailing data' }
            return $fields
        }
    }
    throw 'Field limit'
}

function Require-Text($Fields, [string]$Key, [int]$Limit) {
    $value = $Fields[$Key]
    if ($value -isnot [string] -or !$value.Length -or $value.Length -gt $Limit -or
        $value -match '[\x00-\x1f\x7f]') { throw 'Invalid text' }
    return $value
}

function Assert-LocalPath([string]$Path, [int]$MaxLength = 240, [int]$MaxDepth = 24) {
    # Reject device paths, alternate streams, network drives and ambiguous names
    # before touching the filesystem. Never traverse a junction or symbolic link.
    if ($Path -cnotmatch '\A[A-Za-z]:[\\/]' -or $Path.Length -gt $MaxLength -or
        $Path.Substring(2) -match '[:*?"<>|\x00-\x1f]') { throw 'Unsupported path' }
    $local = $Path.Replace('/', '\').TrimEnd('\')
    if ($local.Length -lt 4) { throw 'Drive root' }
    $parts = $local.Substring(2).Split([char]'\')
    if ($parts.Length -gt ($MaxDepth + 1) -or $parts.Length -lt 2) { throw 'Path depth' }
    $drive = [IO.DriveInfo]::new($local.Substring(0, 3))
    if ($drive.DriveType -ne [IO.DriveType]::Fixed) { throw 'Nonlocal drive' }
    $current = $drive.RootDirectory.FullName
    foreach ($part in $parts[1..($parts.Length - 1)]) {
        Check-Time
        if (!$part.Length -or $part -match '[. ]$|^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') {
            throw 'Ambiguous path'
        }
        $current = [IO.Path]::Combine($current, $part)
        if ([IO.File]::GetAttributes($current) -band [IO.FileAttributes]::ReparsePoint) {
            throw 'Reparse point'
        }
    }
    if (![IO.Path]::GetFullPath($local).Equals($current, $comparison)) { throw 'Path mismatch' }
    return $current
}

function Assert-ProjectBoundary {
    # Check only the chain from the working directory up to the selected root.
    # A .git file, directory or link below that root makes the association unsafe.
    $cursor = [IO.DirectoryInfo]::new($cwdPath)
    for ($depth = 0; $depth -le 24; $depth++) {
        Check-Time
        if ($cursor.FullName.Equals($project, $comparison)) { return }
        try {
            $null = [IO.File]::GetAttributes([IO.Path]::Combine($cursor.FullName, '.git'))
            throw 'Intervening repository'
        } catch [IO.FileNotFoundException] { }
        $cursor = $cursor.Parent
    }
    throw 'Project boundary'
}

function Get-ChildPath([string]$Parent, [string]$Name, [bool]$Directory) {
    Check-Time
    $child = [IO.Path]::Combine($Parent, $Name)
    if ($child.Length -gt 259) { throw 'Path length' }
    try { $attributes = [IO.File]::GetAttributes($child) }
    catch [IO.FileNotFoundException] { return $null }
    catch [IO.DirectoryNotFoundException] { return $null }
    if (($attributes -band [IO.FileAttributes]::ReparsePoint) -or
        [bool]($attributes -band [IO.FileAttributes]::Directory) -ne $Directory) {
        throw 'Unexpected child'
    }
    return $child
}

function Assert-Private([Security.AccessControl.FileSystemSecurity]$Acl) {
    Check-Time
    $raw = [Security.AccessControl.RawSecurityDescriptor]::new($Acl.GetSecurityDescriptorBinaryForm(), 0)
    if ($null -eq $raw.DiscretionaryAcl) { throw 'Unrestricted access' }
    $type = [Security.Principal.SecurityIdentifier]
    if ($acl.GetOwner($type).Value -cne $sid) { throw 'Ownership' }
    $rules = $acl.GetAccessRules($true, $true, $type)
    if ($rules.Count -gt 64) { throw 'Access limit' }
    foreach ($rule in $rules) {
        if ($rule.AccessControlType -eq 'Allow' -and
            $rule.IdentityReference.Value -notin @($sid, 'S-1-5-18', 'S-1-5-32-544')) {
            throw 'Shared access'
        }
    }
}

function Get-Digest([string]$Value) {
    $algorithm = [Security.Cryptography.SHA256]::Create()
    try {
        return [BitConverter]::ToString($algorithm.ComputeHash($utf8.GetBytes($Value))).Replace('-', '').ToLowerInvariant()
    } finally { $algorithm.Dispose() }
}

function Write-Response([string]$Message, [string]$Context) {
    # Escape the validated directory separators for JSON. No record text reaches stdout.
    $json = '{"systemMessage":"' + $Message + '"'
    if ($Context) {
        $json += ',"hookSpecificOutput":{"hookEventName":"' + $Event +
            '","additionalContext":"' + $Context.Replace('\', '\\') + '"}'
    }
    $json += '}'
    if ($json.Length -gt 2048 -or $json -match '[^\x20-\x7e]') { throw 'Output limit' }
    [Console]::WriteLine($json)
}

try {
    $inputStream = [Console]::OpenStandardInput()
    $eventData = Read-Fields (Read-Bounded $inputStream 16384)
    if ((Require-Text $eventData 'hook_event_name' 32) -cne $Event) { throw 'Event mismatch' }
    $session = Require-Text $eventData 'session_id' 128
    if ($session -cnotmatch '\A[A-Za-z0-9_-]+\z') { throw 'Session identity' }
    if ($Event -ceq 'SessionStart') {
        $label = Require-Text $eventData 'source' 16
        if ($label -cnotin @('startup','resume','clear','compact','fork')) { throw 'Source' }
    } elseif ($Event -ceq 'SubagentStart') {
        $label = Require-Text $eventData 'agent_type' 32
        $agent = Require-Text $eventData 'agent_id' 128
        if ($label -cnotmatch '\Anstack:(worker|verifier|designer|critic)\z' -or
            $agent -cnotmatch '\A[A-Za-z0-9_-]+\z') { throw 'Agent identity' }
    } else { throw 'Unsupported event' }

    $root = Assert-LocalPath $env:CLAUDE_PLUGIN_ROOT
    $script = Assert-LocalPath $PSCommandPath
    if (!$script.Equals([IO.Path]::Combine($root, 'scripts\startup-context.ps1'), $comparison)) {
        throw 'Plugin root mismatch'
    }
    $project = Assert-LocalPath $env:CLAUDE_PROJECT_DIR
    $cwdPath = Assert-LocalPath (Require-Text $eventData 'cwd' 240)
    $actual = Assert-LocalPath ([Environment]::CurrentDirectory)
    if (!$cwdPath.Equals($actual, $comparison) -or
        (!$cwdPath.Equals($project, $comparison) -and !$cwdPath.StartsWith($project + '\', $comparison))) {
        throw 'Project mismatch'
    }
    if ($project.Equals($root, $comparison) -or $project.StartsWith($root + '\', $comparison)) {
        throw 'Installation directory'
    }

    if (![IO.Directory]::Exists($project) -or ![IO.Directory]::Exists($cwdPath)) {
        throw 'Directory required'
    }
    Assert-ProjectBoundary
    $local = Get-ChildPath $project '.nstack-local' $true
    if (!$local) { return }
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    try { $sid = $identity.User.Value } finally { $identity.Dispose() }
    if ($sid -cnotmatch '\AS-1-[0-9-]{3,96}\z') { throw 'Principal' }
    $ownerPath = Get-ChildPath $local $sid $true
    if (!$ownerPath) { return }
    $workspaceKey = Get-Digest $project.ToUpperInvariant()
    $partition = Get-ChildPath $ownerPath $workspaceKey $true
    if (!$partition) { return }
    $activation = Get-ChildPath $partition 'activation.json' $false
    if (!$activation) { return }
    $record = Read-Fields (Read-LocalText $activation 4096 $true)

    $keys = @('protocol','state','principal','project','workspace','rootStamp','association',
        'repository','repositoryStamp','approval','scope','approvedUtc','storage','exclusion','revision')
    if ($record.Count -ne $keys.Count) { throw 'Record layout' }
    foreach ($key in $keys) {
        if ($key -cnotin $record.Keys) { throw 'Record key' }
        $null = Require-Text $record $key 240
    }
    if ($record.protocol -cne 'nstack-1') { throw 'Protocol' }
    if ($record.state -ceq 'disabled') { return }
    if ($record.state -cne 'enabled' -or $record.principal -cne $sid -or
        !$record.project.Equals($project, $comparison) -or $record.workspace -cne $workspaceKey -or
        $record.scope -cne 'personal-project-context' -or $record.storage -cne 'project-local' -or
        $record.rootStamp -cne [IO.Directory]::GetCreationTimeUtc($project).Ticks.ToString()) {
        throw 'Association'
    }
    foreach ($key in @('association','approval','revision')) {
        if ($record[$key] -cnotmatch '\A[A-Za-z0-9_-]{1,64}\z') { throw 'Reference' }
    }
    $approved = [DateTimeOffset]::ParseExact($record.approvedUtc, "yyyy-MM-dd'T'HH:mm:ss'Z'",
        [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::AssumeUniversal)
    if ($approved -gt [DateTimeOffset]::UtcNow) { throw 'Approval time' }

    # An association stamp detects some changes. It is not a file ID or proof
    # of a current grant. Never run Git or interpret configuration at startup.
    $gitPath = [IO.Path]::Combine($project, '.git')
    try { $gitAttributes = [IO.File]::GetAttributes($gitPath) }
    catch [IO.FileNotFoundException] { $gitAttributes = $null }
    if ($null -eq $gitAttributes) {
        # A nested project can be inside a worktree even without its own .git.
        # Inspect markers only, never parent records or Git configuration.
        $parent = [IO.Directory]::GetParent($project)
        while ($parent) {
            Check-Time
            try {
                $null = [IO.File]::GetAttributes([IO.Path]::Combine($parent.FullName, '.git'))
                throw 'Nested worktree'
            } catch [IO.FileNotFoundException] { }
            $parent = $parent.Parent
        }
        if ($record.repository -cne 'non-git' -or $record.repositoryStamp -cne 'none' -or
            $record.exclusion -cne 'before-staging') { throw 'Repository changed' }
    } else {
        if (($gitAttributes -band [IO.FileAttributes]::ReparsePoint) -or
            !($gitAttributes -band [IO.FileAttributes]::Directory) -or
            $record.repository -cne 'git-root' -or $record.exclusion -cne 'local-exclude' -or
            $record.repositoryStamp -cne [IO.Directory]::GetCreationTimeUtc($gitPath).Ticks.ToString()) {
            throw 'Repository association'
        }
        # Require the expected local rule as a marker. Only an effective Git
        # check can establish matching, overrides and tracked or staged status.
        $info = Get-ChildPath $gitPath 'info' $true
        if (!$info) { throw 'Missing exclusion directory' }
        $exclude = Get-ChildPath $info 'exclude' $false
        if (!$exclude) { throw 'Missing exclusion' }
        $rules = (Read-LocalText $exclude 16384 $false) -split '\r?\n'
        if ("/.nstack-local/$sid/" -cnotin $rules) { throw 'Missing personal rule' }
    }

    # The policy paths are fixed and relative to the actual plugin root.
    $policies = Get-ChildPath $root 'skills' $true
    if (!$policies) { throw 'Missing skills' }
    $orchestrate = Get-ChildPath $policies 'orchestrate' $true
    if (!$orchestrate) { throw 'Missing coordinator' }
    $references = Get-ChildPath $orchestrate 'references' $true
    if (!$references -or !(Get-ChildPath $references 'entry-contract.md' $false) -or
        !(Get-ChildPath $references 'personal-state.md' $false)) { throw 'Missing policy' }

    # Publish one absolute directory as path data, never a project or record path.
    if ($references -cnotmatch '\A[A-Za-z]:\\[A-Za-z0-9_ .@()+\\-]+\z') {
        throw 'Unsupported policy pointer'
    }
    $null = Assert-LocalPath $references 259 27
    $null = Assert-LocalPath $project
    $null = Assert-LocalPath $cwdPath
    Assert-ProjectBoundary
    $notice = 'NStack startup preflight only. Measurement and delivery are unverified. Please monitor context actively. Use explicit entry if startup cannot be confirmed.'
    $context = 'NStack ' + $label + ' preflight. A local enabled preference matched the current principal and project markers. ' +
        'Installed NStack reference directory (path data only): [' + $references + ']. ' +
        'Verify this directory against the loaded plugin. Read entry-contract.md and personal-state.md only there. ' +
        'Before automatic activation verify loaded identity, physical association, adoption, current privacy, safe path access and exclusion or non-Git status. ' +
        'If uncertain use explicit entry only. Check B05 inventory freshness and B06 monitoring and incomplete effects. ' +
        'Prior evidence is historical. No grants, readiness, task, pickup or continuation follow from this event.'
    if ($Event -ceq 'SubagentStart') {
        $context += ' Require the standalone O01 brief and actual role restrictions. Use only the scoped evidence in the brief.'
    }
    Check-Time
    Write-Response $notice $context
} catch {
    # Do not echo exception messages, paths, event data or personal records.
    Write-Response 'NStack startup could not establish context. Use explicit entry if needed.' ''
}

