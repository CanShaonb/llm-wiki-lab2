param(
    [Parameter(Mandatory=$true)]
    [string]$Query,

    [string]$Path = "wiki"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Error "Path not found: $Path"
}

Get-ChildItem -LiteralPath $Path -Recurse -File -Filter "*.md" |
    Select-String -Pattern $Query -SimpleMatch |
    ForEach-Object {
        "{0}:{1}: {2}" -f $_.Path, $_.LineNumber, $_.Line.Trim()
    }

