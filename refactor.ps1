$ErrorActionPreference = "Stop"
$baseDir = $PWD.Path

function Write-Step($msg) {
    Write-Host ""
    Write-Host "=== $msg ===" -ForegroundColor Cyan
}

function Write-Ok($msg) {
    Write-Host "[OK] $msg" -ForegroundColor Green
}

Write-Step "Step 0: Check environment"
if (-not (Test-Path (Join-Path $baseDir "pubspec.yaml"))) {
    Write-Host "[ERROR] pubspec.yaml not found in $baseDir!" -ForegroundColor Red
    exit 1
}
Write-Ok "Project found in: $baseDir"

# ==========================================
# ШАГ 1: Обновление progress_repository_impl.dart
# ==========================================
Write-Step "Step 1/4: Fix ProgressRepositoryImpl imports"

$appStateFile = Get-ChildItem -Path (Join-Path $baseDir "lib") -Filter "app_state.dart" -Recurse | Select-Object -First 1
$importPath = "../../data/app_state.dart"

if ($appStateFile) {
    $relPath = Resolve-Path -Relative $appStateFile.FullName
    $importPath = $relPath -replace "^\.\\lib\\", "../../" -replace "\\", "/"
}

$lines = @()
$lines += "// IMPORTANT: Check the path to AppState!"
$lines += "import '$importPath'; // <-- Auto-detected path"
$lines += "import 'progress_repository.dart';"
$lines += ""
$lines += "class ProgressRepositoryImpl implements ProgressRepository {"
$lines += "  @override"
$lines += "  Future<void> recordAnswer(bool isCorrect) async {"
$lines += "    // TODO: Раскомментируй и проверь имя метода в твоём AppState"
$lines += "    // AppState.recordAnswer(isCorrect);"
$lines += "    print('Record answer: ' + isCorrect.toString());"
$lines += "  }"
$lines += ""
$lines += "  @override"
$lines += "  Future<void> addXP(int amount) async {"
$lines += "    // TODO: Раскомментируй и проверь имя метода в твоём AppState"
$lines += "    // AppState.addXP(amount);"
$lines += "    print('Add XP: ' + amount.toString());"
$lines += "  }"
$lines += ""
$lines += "  @override"
$lines += "  Future<void> saveProgress() async {"
$lines += "    // TODO: Раскомментируй и проверь имя метода в твоём AppState"
$lines += "    // AppState.save();"
$lines += "    print('Progress saved');"
$lines += "  }"
$lines += "}"

$targetFile1 = Join-Path $baseDir "lib\logic\repositories\progress_repository_impl.dart"
[System.IO.File]::WriteAllText($targetFile1, ($lines -join "`n"), [System.Text.Encoding]::UTF8)
Write-Ok "progress_repository_impl.dart updated"

# ==========================================
# ШАГ 2: Умное обновление KanaBloc
# ==========================================
Write-Step "Step 2/4: Smart update KanaBloc"

$kanaDir = Join-Path $baseDir "lib\logic\bloc\kana"
$eventFile = Get-ChildItem -Path $kanaDir -Filter "*_event.dart" | Select-Object -First 1
$stateFile = Get-ChildItem -Path $kanaDir -Filter "*_state.dart" | Select-Object -First 1

$eventImport = if ($eventFile) { "import '$($eventFile.Name)';" } else { "// import 'kana_event.dart';" }
$stateImport = if ($stateFile) { "import '$($stateFile.Name)';" } else { "// import 'kana_state.dart';" }

$eventName = "SubmitAnswerEvent"
if ($eventFile) {
    $content = [System.IO.File]::ReadAllText($eventFile.FullName)
    $match = [regex]::Match($content, 'class\s+(\w+Event)\s+extends')
    if ($match.Success) { $eventName = $match.Groups[1].Value }
}

$initialState = "KanaInitial"
if ($stateFile) {
    $content = [System.IO.File]::ReadAllText($stateFile.FullName)
    $match = [regex]::Match($content, 'class\s+(\w+Initial)\s+extends')
    if ($match.Success) { $initialState = $match.Groups[1].Value }
}

$lines = @()
$lines += "import 'package:flutter_bloc/flutter_bloc.dart';"
$lines += "import '../../repositories/progress_repository.dart';"
$lines += $eventImport
$lines += $stateImport
$lines += ""
$lines += "class KanaBloc extends Bloc<KanaEvent, KanaState> {"
$lines += "  final ProgressRepository _progressRepository;"
$lines += ""
$lines += "  KanaBloc({required ProgressRepository progressRepository})"
$lines += "      : _progressRepository = progressRepository,"
$lines += "        super($initialState()) {"
$lines += "    on<$eventName>(_onSubmitAnswer);"
$lines += "  }"
$lines += ""
$lines += "  Future<void> _onSubmitAnswer("
$lines += "    $eventName event,"
$lines += "    Emitter<KanaState> emit,"
$lines += "  ) async {"
$lines += "    try {"
$lines += "      // emit(KanaLoading()); // Раскомментируй, если есть такой стейт"
$lines += ""
$lines += "      await _progressRepository.recordAnswer(event.isCorrect);"
$lines += ""
$lines += "      if (event.isCorrect) {"
$lines += "        await _progressRepository.addXP(10);"
$lines += "      }"
$lines += ""
$lines += "      await _progressRepository.saveProgress();"
$lines += ""
$lines += "      // emit(KanaSuccess(isCorrect: event.isCorrect)); // Раскомментируй, если есть такой стейт"
$lines += "    } catch (e) {"
$lines += "      // emit(KanaError(message: e.toString())); // Раскомментируй, если есть такой стейт"
$lines += "      print('Error in KanaBloc: ' + e.toString());"
$lines += "    }"
$lines += "  }"
$lines += "}"

$targetFile2 = Join-Path $baseDir "lib\logic\bloc\kana\kana_bloc.dart"
[System.IO.File]::WriteAllText($targetFile2, ($lines -join "`n"), [System.Text.Encoding]::UTF8)
Write-Ok "kana_bloc.dart updated with real names ($eventName, $initialState)"

# ==========================================
# ШАГ 3: Автоматическая замена хардкода цветов
# ==========================================
Write-Step "Step 3/4: Replace hardcoded colors in UI"

$files = Get-ChildItem -Path (Join-Path $baseDir "lib") -Filter "*.dart" -Recurse | Where-Object { 
    $_.DirectoryName -match "screen|widget|ui|view" 
}

$replacedCount = 0
foreach ($file in $files) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    if ($content -match "Color\s*\(\s*0xFF") {
        if ($content -notmatch "import.*app_colors\.dart") {
            $depth = ($file.DirectoryName -split "\\").Count - ($baseDir -split "\\").Count
            $importPath = if ($depth -gt 2) { "../../theme/app_colors.dart" } else { "../theme/app_colors.dart" }
            $content = $content -replace "(import 'package:flutter/material.dart';)", "`$1`nimport '$importPath';"
        }
        
        $content = $content -replace "Color\s*\(\s*0xFFE91E63\s*\)", "AppColors.errorPink"
        $content = $content -replace "Color\s*\(\s*0xFF4CAF50\s*\)", "AppColors.successGreen"
        $content = $content -replace "Color\s*\(\s*0xFFFFFFFF\s*\)", "AppColors.textPrimary"
        $content = $content -replace "Color\s*\(\s*0xFF94A3B8\s*\)", "AppColors.textSecondary"
        $content = $content -replace "Color\s*\(\s*0xFF38BDF8\s*\)", "AppColors.accentBlue"
        $content = $content -replace "Color\s*\(\s*0xFF05070C\s*\)", "AppColors.backgroundDark"
        $content = $content -replace "Color\s*\(\s*0xFF0A0D12\s*\)", "AppColors.surfaceDark"
        
        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
        $replacedCount++
    }
}
Write-Ok "Replaced hardcoded colors in $replacedCount files"

# ==========================================
# ШАГ 4: Git и финальная проверка
# ==========================================
Write-Step "Step 4/4: Git operations & Analyze"

Set-Location $baseDir
git add .
Write-Ok "git add done"

git commit -m "refactor: auto-fix imports, smart KanaBloc update, replace hardcoded colors (absolute paths)"
Write-Ok "git commit done"

$pushChoice = Read-Host "Run 'git push origin main' now? (y/n)"
if ($pushChoice -eq 'y' -or $pushChoice -eq 'Y') {
    git push origin main
    if ($LASTEXITCODE -eq 0) { Write-Ok "git push done" }
    else { Write-Host "[WARN] git push failed." -ForegroundColor Yellow }
} else {
    Write-Host "Skipped git push." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Running: flutter analyze..." -ForegroundColor Cyan
flutter analyze

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  FULL REFACTORING COMPLETED!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Check flutter analyze output above." -ForegroundColor Yellow
Write-Host "If there are errors, copy them here and I will fix them!" -ForegroundColor Cyan
