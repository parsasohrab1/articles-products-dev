[CmdletBinding()]
param(
    [string]$TargetRepoUrl = "https://github.com/parsasohrab1/articles-products-dev.git",
    [string]$SourceRepoUrl = "https://github.com/parsasohrab1/articles-manuscripts.git",
    [string]$TargetPath = (Join-Path (Get-Location) "articles-products-dev"),
    [string]$ArchiveSubdir = "manuscripts-archive/articles-manuscripts-main",
    [switch]$ConfirmTargetIsPrivate,
    [switch]$CommitAndPush
)

$ErrorActionPreference = "Stop"
function Invoke-Git {
    param([string]$Directory, [string[]]$Arguments)
    & git -C $Directory @Arguments
    if ($LASTEXITCODE -ne 0) { throw "git $($Arguments -join ' ') failed (exit $LASTEXITCODE)" }
}

if (-not $ConfirmTargetIsPrivate) {
    throw "STOP: articles-products-dev is currently Public. First make the destination Private in GitHub, then rerun with -ConfirmTargetIsPrivate."
}
if (-not $CommitAndPush) {
    throw "STOP: dry-run guard. After reviewing the destination and archive path, rerun with -CommitAndPush."
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw "Git is required." }

if (-not (Test-Path (Join-Path $TargetPath ".git"))) {
    git clone --branch main $TargetRepoUrl $TargetPath
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone target repository." }
}
$branch = (& git -C $TargetPath branch --show-current).Trim()
if ($branch -ne "main") { throw "Target checkout must be on main; found '$branch'." }
$dirty = & git -C $TargetPath status --porcelain
if ($dirty) { throw "Target worktree is not clean. Commit or stash local changes before migration." }

Invoke-Git $TargetPath @("fetch", "origin", "main")
Invoke-Git $TargetPath @("pull", "--ff-only", "origin", "main")

$destination = Join-Path $TargetPath $ArchiveSubdir
if (Test-Path $destination) { throw "Archive destination already exists; refusing to overwrite: $destination" }

$temp = Join-Path ([System.IO.Path]::GetTempPath()) ("articles-migration-" + [guid]::NewGuid().ToString("N"))
$sourceCheckout = Join-Path $temp "source"
$stage = Join-Path $temp "stage"
$zip = Join-Path $temp "source-main.zip"
New-Item -ItemType Directory -Path $stage -Force | Out-Null
try {
    git clone --branch main --single-branch $SourceRepoUrl $sourceCheckout
    if ($LASTEXITCODE -ne 0) { throw "Failed to clone source repository." }

    $sourceDirty = & git -C $sourceCheckout status --porcelain
    if ($sourceDirty) { throw "Cloned source worktree is unexpectedly dirty." }

    $gitlinks = & git -C $sourceCheckout ls-tree -r HEAD
    if ($gitlinks -match "^160000 ") {
        throw "Source includes nested git submodules. Migrate and validate those separately before proceeding."
    }
    $lfsFiles = & git -C $sourceCheckout lfs ls-files 2>$null
    if ($LASTEXITCODE -eq 0 -and $lfsFiles) {
        throw "Source uses Git LFS. Verify actual LFS objects are available and adapt this process before copying."
    }

    $sourcePaths = @(& git -C $sourceCheckout ls-tree -r --name-only HEAD)
    if ($LASTEXITCODE -ne 0 -or $sourcePaths.Count -eq 0) { throw "Could not enumerate tracked source files." }

    & git -C $sourceCheckout archive --format=zip --output="$zip" HEAD
    if ($LASTEXITCODE -ne 0) { throw "git archive failed." }
    Expand-Archive -LiteralPath $zip -DestinationPath $stage -Force

    $stageFiles = @(Get-ChildItem -LiteralPath $stage -File -Recurse -Force)
    if ($stageFiles.Count -ne $sourcePaths.Count) {
        throw "File-count mismatch. Git tracks $($sourcePaths.Count) files; archive extracted $($stageFiles.Count)."
    }

    $manifest = foreach ($relative in $sourcePaths) {
        $sourceFile = Join-Path $sourceCheckout $relative
        $stagedFile = Join-Path $stage $relative
        if (-not (Test-Path -LiteralPath $stagedFile -PathType Leaf)) {
            throw "Missing archived file: $relative"
        }
        $sourceHash = (Get-FileHash -LiteralPath $sourceFile -Algorithm SHA256).Hash
        $stageHash = (Get-FileHash -LiteralPath $stagedFile -Algorithm SHA256).Hash
        if ($sourceHash -ne $stageHash) { throw "SHA-256 mismatch: $relative" }
        [pscustomobject]@{
            path = $relative
            bytes = (Get-Item -LiteralPath $stagedFile).Length
            sha256 = $stageHash
        }
    }

    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Get-ChildItem -LiteralPath $stage -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse -Force
    }
    $manifest | Export-Csv -LiteralPath (Join-Path $destination "MIGRATION-MANIFEST.csv") -NoTypeInformation -Encoding UTF8

    $copiedFiles = @(Get-ChildItem -LiteralPath $destination -File -Recurse -Force | Where-Object { $_.Name -ne "MIGRATION-MANIFEST.csv" })
    if ($copiedFiles.Count -ne $sourcePaths.Count) {
        throw "Post-copy file-count mismatch. Source=$($sourcePaths.Count), copied=$($copiedFiles.Count)."
    }

    Invoke-Git $TargetPath @("add", "--", $ArchiveSubdir)
    $staged = & git -C $TargetPath diff --cached --name-only
    if (-not $staged) { throw "No staged archive changes were detected; refusing to create an empty commit." }

    Invoke-Git $TargetPath @("commit", "-m", "Archive articles-manuscripts main snapshot with SHA-256 manifest")
    Invoke-Git $TargetPath @("push", "origin", "main")

    Write-Host "SUCCESS: archived $($sourcePaths.Count) tracked files under $ArchiveSubdir and pushed to main."
    Write-Host "The source repository was NOT deleted."
    Write-Host "Do not delete articles-manuscripts until the i-petro articles/ submodule has been migrated and verified."
}
finally {
    if (Test-Path $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
}
