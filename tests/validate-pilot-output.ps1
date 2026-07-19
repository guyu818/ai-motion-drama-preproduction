param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectRoot
)

$requiredFiles = @(
    '00_project-manifest.md',
    '01_story-bible.md',
    '02_episode-script.md',
    '03_character-look-sheets.md',
    '04_scene-and-prop-cards.md',
    '05_director-shot-list.md',
    '06_image2-generation-tasks.md',
    '07_grok-manual-handoff.md'
)

foreach ($file in $requiredFiles) {
    $path = Join-Path $ProjectRoot $file
    if (-not (Test-Path -LiteralPath $path)) {
        Write-Error "Missing delivery file: $file"
        exit 1
    }
}

$shotList = Get-Content -Raw (Join-Path $ProjectRoot '05_director-shot-list.md')
$imageTasks = Get-Content -Raw (Join-Path $ProjectRoot '06_image2-generation-tasks.md')
$grokCards = Get-Content -Raw (Join-Path $ProjectRoot '07_grok-manual-handoff.md')

foreach ($number in 1..12) {
    $shotId = 'S{0:d2}' -f $number
    foreach ($document in @(
        @{ Name = 'shot list'; Content = $shotList },
        @{ Name = 'Image2 tasks'; Content = $imageTasks },
        @{ Name = 'Grok handoff'; Content = $grokCards }
    )) {
        if ($document.Content -notmatch [regex]::Escape($shotId)) {
            Write-Error "Missing $shotId in $($document.Name)"
            exit 1
        }
    }
}

if ($grokCards -match '(?i)api\.x\.ai|/v1/videos|curl|python.*xai|自动生成视频') {
    Write-Error 'Grok handoff violates the manual-only video boundary.'
    exit 1
}

Write-Output 'Pilot output is valid.'
