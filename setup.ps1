# Collega le skill di questo repo a Claude Code e Codex, e le regole globali a Codex (Windows).
# Uso: .\setup.ps1              collega skill e AGENTS.md
#      .\setup.ps1 -ThirdParty  installa anche le skill di terzi elencate in third-party.txt
#      .\setup.ps1 -CodexPlugins installa i plugin Codex
param([switch]$ThirdParty, [switch]$CodexPlugins)
$ErrorActionPreference = 'Stop'

$repo = $PSScriptRoot
$userHome = $env:USERPROFILE
$roots = @("$userHome\.agents\skills", "$userHome\.claude\skills", "$userHome\.codex\skills")
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
# Skill che Claude Code riceve già come plugin: non si collegano in ~/.claude/skills.
$claudePlugins = @('frontend-design')

function Set-SkillLink([string]$path, [string]$target) {
    $entry = [System.IO.DirectoryInfo]::new($path)
    if ([int]$entry.Attributes -ne -1) {
        if ($entry.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            # Rimuove solo il collegamento, mai la cartella a cui punta.
            [System.IO.Directory]::Delete($path)
        } else {
            Write-Warning "$path è una cartella vera, non un collegamento: la lascio com'è."
            return
        }
    }
    New-Item -ItemType Junction -Path $path -Target $target | Out-Null
}

# 1. Skill personali e skill di terzi senza fonte registrata
$skillDirs = @(Get-ChildItem -Directory "$repo\skills", "$repo\vendor" -ErrorAction SilentlyContinue)
foreach ($root in $roots) {
    New-Item -ItemType Directory -Force -Path $root | Out-Null
    foreach ($dir in $skillDirs) {
        $path = Join-Path $root $dir.Name
        if ($root -eq "$userHome\.claude\skills" -and $claudePlugins -contains $dir.Name) {
            # Rimuove solo il collegamento creato in passato da questo setup.
            $old = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
            if ($old -and $old.LinkType -and $old.Target -contains $dir.FullName) { [System.IO.Directory]::Delete($path) }
            continue
        }
        Set-SkillLink $path $dir.FullName
    }
}
Write-Host "Skill collegate: $($skillDirs.Count) in $($roots.Count) cartelle (in Claude Code escluse: $($claudePlugins -join ', '))."

# 2. Regole globali per Codex: hard link al file del repo (i symlink richiedono la modalità sviluppatore)
$codexRules = "$userHome\.codex\AGENTS.md"
$repoRules = "$repo\AGENTS.md"
New-Item -ItemType Directory -Force -Path (Split-Path $codexRules) | Out-Null
if (Test-Path -LiteralPath $codexRules) {
    $same = (Get-FileHash -LiteralPath $codexRules).Hash -eq (Get-FileHash -LiteralPath $repoRules).Hash
    if ($same) { Remove-Item -LiteralPath $codexRules } else { Rename-Item -LiteralPath $codexRules "AGENTS.md.bak-$stamp" }
}
New-Item -ItemType HardLink -Path $codexRules -Target $repoRules | Out-Null
Write-Host "Regole globali collegate: $codexRules."

# 3. Hook git: dopo pull o checkout il setup riparte da solo
git -C $repo config core.hooksPath .githooks

# 4. Facoltativo: skill di terzi con fonte registrata
if ($ThirdParty) {
    Get-Content "$repo\third-party.txt" | Where-Object { $_ -and -not $_.StartsWith('#') } | ForEach-Object {
        $source, $skill = $_ -split '\s+'
        npx -y skills add $source -g -s $skill -y
        if ($LASTEXITCODE -ne 0) { throw "Installazione fallita per $skill" }
    }
}

if ($CodexPlugins) {
    foreach ($plugin in 'product-design', 'codex-security') {
        codex plugin add "$plugin@openai-curated-remote"
        if ($LASTEXITCODE -ne 0) { throw "Installazione fallita per $plugin" }
    }
}
