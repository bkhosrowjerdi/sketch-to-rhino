# Detect by default. -Install explicitly enables installation of the missing package.
[CmdletBinding()]
param(
    [string]$SystemDirectory,
    [switch]$Install
)

function Invoke-RhinoYak {
    param([string]$YakPath, [string[]]$Arguments)
    $output = & $YakPath @Arguments 2>&1
    return @{ ExitCode = $LASTEXITCODE; Output = ($output -join "`n") }
}

function Invoke-RhinoSetup {
    param([string]$SystemDirectory, [switch]$Install)
    $result = [ordered]@{
        status = 'rhino_missing'
        changed = $false
        package = 'Rhino-MCP-Platform'
        rhino_major_version = 8
        yak_path = $null
        connection_verified = $false
        detail = $null
        next_steps = @()
    }
    if (-not $SystemDirectory) {
        $programFilesPath = [Environment]::GetFolderPath('ProgramFiles')
        if ($programFilesPath) { $SystemDirectory = Join-Path $programFilesPath 'Rhino 8/System' }
    }
    if (-not $SystemDirectory -or -not (Test-Path -LiteralPath (Join-Path $SystemDirectory 'Rhino.exe') -PathType Leaf)) {
        $result.next_steps = @('Locate Rhino 8; for a custom installation supply -SystemDirectory. Rhino itself is not installed by this helper.')
        return [pscustomobject]$result
    }
    $yak = Join-Path $SystemDirectory 'Yak.exe'
    if (-not (Test-Path -LiteralPath $yak -PathType Leaf)) {
        $result.status = 'yak_missing'
        $result.next_steps = @('Locate the Yak.exe shipped with Rhino 8, or use Rhino PackageManager.')
        return [pscustomobject]$result
    }
    $result.yak_path = (Resolve-Path -LiteralPath $yak).Path
    try {
        $listed = Invoke-RhinoYak -YakPath $result.yak_path -Arguments @('list')
    } catch {
        $result.status = 'inspection_failed'
        $result.detail = $_.Exception.Message
        return [pscustomobject]$result
    }
    if ($listed.ExitCode -ne 0) {
        $result.status = 'inspection_failed'
        $result.detail = $listed.Output
        return [pscustomobject]$result
    }
    $packagePattern = '(?im)^\s*Rhino-MCP-Platform(?:\s|$)'
    $result.next_steps = @('Open Rhino 8. If newly installed, save your work and restart Rhino yourself.',
        'Run MCPStart. Run MCPConnect to obtain this installation''s actual Router command and arguments.',
        'Register the verified Router with the local host if missing; preserve existing settings. Restart the host if needed.',
        'Read an actual Rhino document through MCP before reporting the connection ready.')
    if ($listed.Output -match $packagePattern) {
        $result.status = 'package_installed'
        return [pscustomobject]$result
    }
    if (-not $Install) {
        $result.status = 'package_missing'
        return [pscustomobject]$result
    }
    try {
        $installed = Invoke-RhinoYak -YakPath $result.yak_path -Arguments @('install', '--source=https://yak.rhino3d.com/', 'Rhino-MCP-Platform')
        if ($installed.ExitCode -ne 0) {
            $result.status = 'install_failed'
            $result.detail = $installed.Output
            return [pscustomobject]$result
        }
        $result.changed = $true
        $result.status = 'install_unverified'
        $confirmed = Invoke-RhinoYak -YakPath $result.yak_path -Arguments @('list')
        if ($confirmed.ExitCode -eq 0 -and $confirmed.Output -match $packagePattern) {
            $result.status = 'restart_required'
        } else {
            $result.detail = $confirmed.Output
        }
    } catch {
        $result.status = 'install_unverified'
        $result.detail = $_.Exception.Message
    }
    return [pscustomobject]$result
}

if ($MyInvocation.InvocationName -ne '.') {
    $outcome = Invoke-RhinoSetup -SystemDirectory $SystemDirectory -Install:$Install
    $outcome | ConvertTo-Json -Depth 6
    if ($outcome.status -in @('inspection_failed', 'install_failed', 'install_unverified', 'rhino_missing', 'yak_missing')) { exit 1 }
}
