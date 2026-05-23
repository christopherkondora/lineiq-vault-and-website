# Generates 5 consistent images for LineiQ demo site via higgsfield CLI.
# Runs them as parallel background jobs.

$ErrorActionPreference = 'Stop'
$outDir = Join-Path $PSScriptRoot "..\web\public\work"
$outDir = (Resolve-Path $outDir).Path

$styleSuffix = "Shot on 35mm film, high-contrast editorial monochrome with a single subtle muted red accent, soft directional natural light, premium minimal Awwwards-grade aesthetic, fine film grain, cinematic composition, architectural framing, negative space, restrained mood, no text, no logos."

$images = @(
    @{ name = "klient";  prompt = "A designer's hands working on a sleek minimalist laptop on a matte black desk, abstract UI dashboard reflected on the screen surface, a small red pencil resting beside the laptop. $styleSuffix" }
    @{ name = "helios";  prompt = "Interior of a minimalist modern medical clinic waiting area, white walls, polished concrete floor, one solitary red chair as a focal accent, large window casting long shadows, no people. $styleSuffix" }
    @{ name = "miert";   prompt = "A studio microphone in a dark recording booth, single shaft of warm light cutting across the frame, hint of red gel on a far wall, intimate close-up composition, podcast atmosphere. $styleSuffix" }
    @{ name = "kova";    prompt = "An open hardcover notebook with handwritten notes, fountain pen, a single red bookmark ribbon, glass of water, on a warm wooden desk, blurred figure of a teacher gesturing in the background. $styleSuffix" }
    @{ name = "studio";  prompt = "Architectural interior of a creative studio loft, tall industrial window, wooden parquet floor, a single tall plant, white walls, a small red object on a shelf as the only color note, no people, calm and spacious. $styleSuffix" }
)

$jobs = @()
foreach ($img in $images) {
    $name = $img.name
    $prompt = $img.prompt
    Write-Host "→ Launching $name ..."
    $jobs += Start-Job -ArgumentList $name, $prompt, $outDir -ScriptBlock {
        param($name, $prompt, $outDir)
        $output = & higgsfield generate create gpt_image_2 `
            --prompt $prompt `
            --aspect_ratio "3:4" `
            --quality "high" `
            --resolution "2k" `
            --wait 2>&1
        $output | Out-File -FilePath (Join-Path $outDir "$name.log") -Encoding utf8
        # Extract URL
        $url = ($output | Select-String -Pattern 'https://\S+\.(jpe?g|png|webp)' -AllMatches).Matches | Select-Object -First 1 -ExpandProperty Value
        if ($url) {
            $destPath = Join-Path $outDir "$name.jpg"
            Invoke-WebRequest -Uri $url -OutFile $destPath -UseBasicParsing
            Write-Output "[$name] OK → $destPath"
        } else {
            Write-Output "[$name] NO URL. See log."
        }
    }
}

Write-Host "Waiting for $($jobs.Count) jobs..."
$jobs | Wait-Job | Out-Null
$jobs | Receive-Job
$jobs | Remove-Job
Write-Host "Done."
