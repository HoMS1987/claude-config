#Requires -Version 7
# Tests for statusline.ps1. Feeds it JSON like Claude Code does and exits with 1 on failure.
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$OutputEncoding = [Text.UTF8Encoding]::new($false)

$script = Join-Path $PSScriptRoot '..' 'statusline.ps1'
$failures = 0

function Get-StatusLine($rateLimits) {
    $json = @{ cwd = [IO.Path]::GetTempPath(); rate_limits = $rateLimits } | ConvertTo-Json -Depth 5
    $line = $json | pwsh -NoProfile -File $script
    $line -replace "$([char]27)\[\d+m", ''
}

function Test-Case($name, $rateLimits, $expected) {
    $line = Get-StatusLine $rateLimits
    if ($line.EndsWith($expected)) { Write-Host "PASS $name" }
    else {
        Write-Host "FAIL $name`n     expected end: $expected`n     actual:       $line"
        $script:failures++
    }
}

# Two different days and times, so that mixing up the windows is noticed.
$five = [DateTimeOffset][DateTime]'2026-12-22T19:00:00'
$seven = [DateTimeOffset][DateTime]'2026-12-25T08:30:00'
$day = $seven.LocalDateTime.ToString('ddd')

Test-Case '5h shows the reset time, 7d the weekday and time' @{
    five_hour = @{ used_percentage = 22; resets_at = $five.ToUnixTimeSeconds() }
    seven_day = @{ used_percentage = 11; resets_at = $seven.ToUnixTimeSeconds() }
} "5h 22% ↻ 19:00 7d 11% ↻ $day 08:30"

Test-Case 'Without a reset time only the usage is shown' @{
    five_hour = @{ used_percentage = 22 }
    seven_day = @{ used_percentage = 11 }
} '5h 22% 7d 11%'

if ($failures) { exit 1 }
