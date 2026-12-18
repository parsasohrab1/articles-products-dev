[CmdletBinding()]
param(
    [string]$DestinationRoot = 'C:\Users\asus\Documents\companies\petro pala toos\AI\products\clones\articles-products-dev\iran articles',
    [string]$SourceRepoUrl = 'https://github.com/parsasohrab1/articles-manuscripts.git',
    [string]$WorkRoot = (Join-Path $env:TEMP 'iran-articles-selected-sync'),
    [switch]$RefreshSource
)
$ErrorActionPreference = 'Stop'
$selected = @(
    [pscustomobject]@{ Category='medical'; Key='HQCA'; Aliases=@('HQCA','Hybrid-Quantum-Classical','Hybrid Quantum-Classical Simulator') },
    [pscustomobject]@{ Category='medical'; Key='Barekat-Genomics'; Aliases=@('barekat-Genomics','Barekat Genomics','Integrated Genomic and Pharmacogenomic') },
    [pscustomobject]@{ Category='medical'; Key='CAR-T-Platform'; Aliases=@('Personalized-CAR-T','Personalized CAR-T','CAR-T Cell Therapies') },
    [pscustomobject]@{ Category='industrial'; Key='StratGuard'; Aliases=@('StratGuard','stratguard-facies') },
    [pscustomobject]@{ Category='industrial'; Key='HydroGate'; Aliases=@('HydroGate','hydrogate-streamflow') },
    [pscustomobject]@{ Category='industrial'; Key='EORScreen'; Aliases=@('EORScreen','Field-grouped sets for historical enhanced-oil-recovery','iEOR') }
)
function Invoke-Git([string]$Directory, [string[]]$Arguments) {
    & git -C $Directory @Arguments
    if ($LASTEXITCODE -ne 0) { throw "git $($Arguments -join ' ') failed in $Directory (exit $LASTEXITCODE)" }
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'Git is required.' }
New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
New-Item -ItemType Directory -Path $WorkRoot -Force | Out-Null
$sourcePath = Join-Path $WorkRoot 'articles-manuscripts'
if ($RefreshSource -and (Test-Path $sourcePath)) { Remove-Item -LiteralPath $sourcePath -Recurse -Force }
if (-not (Test-Path (Join-Path $sourcePath '.git'))) {
    git clone --depth 1 --branch main $SourceRepoUrl $sourcePath
    if ($LASTEXITCODE -ne 0) { throw 'Could not clone articles-manuscripts.' }
} else {
    Invoke-Git $sourcePath @('fetch','origin','main')
    Invoke-Git $sourcePath @('pull','--ff-only','origin','main')
}
$tracked = @(& git -C $sourcePath ls-files)
if ($LASTEXITCODE -ne 0 -or $tracked.Count -eq 0) { throw 'Could not enumerate tracked manuscript files.' }
$allowed = @('.docx','.doc','.pdf','.tex','.md','.bib','.xlsx','.csv','.tsv','.png','.jpg','.jpeg','.svg','.zip')
$manifest = [System.Collections.Generic.List[object]]::new()
$copiedCount = 0
foreach ($item in $selected) {
    $articlePath = Join-Path (Join-Path $DestinationRoot $item.Category) $item.Key
    New-Item -ItemType Directory -Path $articlePath -Force | Out-Null
    $hits = @($tracked | Where-Object {
        $candidate = $_; $matched = $false
        foreach ($alias in $item.Aliases) {
            if ($candidate.IndexOf($alias, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) { $matched = $true; break }
        }
        $matched -and ($allowed -contains [System.IO.Path]::GetExtension($candidate).ToLowerInvariant())
    })
    foreach ($relative in $hits) {
        $sourceFile = Join-Path $sourcePath $relative
        if (-not (Test-Path -LiteralPath $sourceFile -PathType Leaf)) { continue }
        $targetFile = Join-Path $articlePath $relative
        New-Item -ItemType Directory -Path (Split-Path -Parent $targetFile) -Force | Out-Null
        Copy-Item -LiteralPath $sourceFile -Destination $targetFile -Force
        $hash = (Get-FileHash -LiteralPath $targetFile -Algorithm SHA256).Hash
        $manifest.Add([pscustomobject]@{ category=$item.Category; article=$item.Key; source_path=$relative; destination_path=$targetFile; sha256=$hash; bytes=(Get-Item -LiteralPath $targetFile).Length })
        $copiedCount++
    }
    if ($hits.Count -eq 0) { $manifest.Add([pscustomobject]@{ category=$item.Category; article=$item.Key; source_path='NOT_FOUND'; destination_path=$articlePath; sha256=''; bytes=0 }) }
}
$reportPath = Join-Path $DestinationRoot 'SELECTED-ARTICLES-COPY-REPORT.csv'
$manifest | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
$missing = @($manifest | Where-Object { $_.source_path -eq 'NOT_FOUND' })
Write-Host "Selected manuscripts copied: $copiedCount"
Write-Host "Destination: $DestinationRoot"
Write-Host "Missing selections: $($missing.Count)"
Write-Host "Report: $reportPath"
if ($missing.Count -gt 0) { Write-Warning ('No matching tracked manuscript paths found for: ' + (($missing | ForEach-Object {$_.article}) -join ', ')) }
