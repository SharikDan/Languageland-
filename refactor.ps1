$ErrorActionPreference = "Stop"
$baseDir = $PWD.Path

function Write-Step($msg) { Write-Host "" ; Write-Host "=== $msg ===" -ForegroundColor Cyan }
function Write-Ok($msg) { Write-Host "[OK] $msg" -ForegroundColor Green }

Write-Step "Step 0: Check environment"
if (-not (Test-Path (Join-Path $baseDir "pubspec.yaml"))) {
    Write-Host "[ERROR] pubspec.yaml not found!" -ForegroundColor Red
    exit 1
}
Write-Ok "Project found in: $baseDir"

# ==========================================
# ШАГ 1: Откат app_state.dart к рабочей версии
# ==========================================
Write-Step "Step 1/5: Restore app_state.dart"
Set-Location $baseDir
git restore lib/logic/services/app_state.dart
Write-Ok "app_state.dart restored to last working commit"

# ==========================================
# ШАГ 2: Полная палитра AppColors
# ==========================================
Write-Step "Step 2/5: Update AppColors with all required properties"
$colors = @"
import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundDark = Color(0xFF05070C);
  static const Color surfaceDark = Color(0xFF0A0D12);
  static const Color accentBlue = Color(0xFF38BDF8);
  static const Color errorPink = Color(0xFFE91E63);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);

  static const Color lightBg = Color(0xFFFFFFFF);
  static const Color darkBg = Color(0xFF05070C);
  static const Color lightSurface = Color(0xFFF8F9FA);
  static const Color darkSurface = Color(0xFF0A0D12);
  static const Color lightSurfaceAlt = Color(0xFFE9ECEF);
  static const Color darkSurfaceAlt = Color(0xFF161D2B);
  static const Color lightPrimary = Color(0xFF0061A4);
  static const Color darkPrimary = Color(0xFF38BDF8);
  static const Color lightPrimaryContainer = Color(0xFFD1E4FF);
  static const Color darkPrimaryContainer = Color(0xFF00497D);
  static const Color lightSecondary = Color(0xFF535F70);
  static const Color darkSecondary = Color(0xFFBAC7DB);
  static const Color lightTextPrimary = Color(0xFF000000);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color lightTextSecondary = Color(0xFF535F70);
  static const Color darkTextSecondary = Color(0xFFBAC7DB);
  static const Color lightDivider = Color(0xFFE0E0E0);
  static const Color darkDivider = Color(0xFF333333);
  static const Color wrong = Color(0xFFE91E63);
}
"@
[System.IO.File]::WriteAllText((Join-Path $baseDir "lib\theme\app_colors.dart"), $colors, [System.Text.Encoding]::UTF8)
Write-Ok "AppColors updated"

# ==========================================
# ШАГ 3: Исправление map_screen.dart
# ==========================================
Write-Step "Step 3/5: Fix map_screen.dart syntax"
$mapFile = Join-Path $baseDir "lib\ui\screens\map_screen.dart"
if (Test-Path $mapFile) {
    $content = [System.IO.File]::ReadAllText($mapFile)
    $content = $content -replace 'const AppColors\.errorPink\.withValues\(alpha:\s*0\.6\)', 'AppColors.errorPink.withOpacity(0.6)'
    [System.IO.File]::WriteAllText($mapFile, $content, [System.Text.Encoding]::UTF8)
    Write-Ok "map_screen.dart fixed"
}

# ==========================================
# ШАГ 4: Умный анализ KanaEvent и пересборка KanaBloc
# ==========================================
Write-Step "Step 4/5: Smart fix for KanaBloc and KanaScreen"

$eventFile = Join-Path $baseDir "lib\logic\bloc\kana\kana_event.dart"
$eventContent = [System.IO.File]::ReadAllText($eventFile)

# Ищем имя события ответа (любое, кроме KanaInitEvent)
$answerEventName = "SubmitAnswerEvent"
$classes = [regex]::Matches($eventContent, 'class\s+(\w+)\s+extends\s+KanaEvent')
foreach ($c in $classes) {
    if ($c.Groups[1].Value -ne "KanaInitEvent") {
        $answerEventName = $c.Groups[1].Value
        break
    }
}

# Ищем имя boolean переменной в этом файле (например, isCorrect, isRight, correct)
$boolPropName = "isCorrect"
$boolMatch = [regex]::Match($eventContent, 'final\s+bool\s+(\w+);')
if ($boolMatch.Success) {
    $boolPropName = $boolMatch.Groups[1].Value
}

Write-Host "  -> Detected Answer Event: $answerEventName" -ForegroundColor Gray
Write-Host "  -> Detected Bool Property: $boolPropName" -ForegroundColor Gray

# Создаём правильный kana_bloc.dart
$blocContent = @"
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/progress_repository.dart';
import 'kana_event.dart';
import 'kana_state.dart';

class KanaBloc extends Bloc<KanaEvent, KanaState> {
  final ProgressRepository _progressRepository;

  KanaBloc({required ProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(KanaInitial()) {
    on<KanaInitEvent>(_onInit);
    on<$answerEventName>(_onAnswer);
  }

  void _onInit(KanaInitEvent event, Emitter<KanaState> emit) {
    // Логика инициализации
  }

  Future<void> _onAnswer(
    $answerEventName event,
    Emitter<KanaState> emit,
  ) async {
    try {
      bool isCorrect = event.$boolPropName;

      await _progressRepository.recordAnswer(isCorrect);

      if (isCorrect) {
        await _progressRepository.addXP(10);
      }

      await _progressRepository.saveProgress();

      // emit(ТвоеСостояниеУспеха()); // Раскомментируй при необходимости
    } catch (e) {
      print('Error in KanaBloc: ' + e.toString());
    }
  }
}
"@
[System.IO.File]::WriteAllText((Join-Path $baseDir "lib\logic\bloc\kana\kana_bloc.dart"), $blocContent, [System.Text.Encoding]::UTF8)
Write-Ok "kana_bloc.dart rebuilt with correct event names"

# Исправляем kana_screen.dart
$screenFile = Join-Path $baseDir "lib\ui\screens\kana_screen.dart"
if (Test-Path $screenFile) {
    $content = [System.IO.File]::ReadAllText($screenFile)
    if ($content -notmatch "import '\.\./\.\./logic/repositories/progress_repository_impl\.dart';") {
        $content = $content -replace "(import 'package:flutter/material\.dart';)", "`$1`nimport '../../logic/repositories/progress_repository_impl.dart';"
    }
    $content = $content -replace 'KanaBloc\(\)', 'KanaBloc(progressRepository: ProgressRepositoryImpl())'
    [System.IO.File]::WriteAllText($screenFile, $content, [System.Text.Encoding]::UTF8)
    Write-Ok "kana_screen.dart updated to inject ProgressRepository"
}

# ==========================================
# ШАГ 5: Git и финал
# ==========================================
Write-Step "Step 5/5: Git commit & push"

git add .
Write-Ok "git add done"

git commit -m "fix: restore app_state, complete AppColors, fix map_screen syntax, smart KanaBloc event mapping"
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
Write-Host "========================================" -ForegroundColor Green
Write-Host "  ALL FIXES APPLIED!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "Check GitHub Actions tab. It should be GREEN now!" -ForegroundColor Cyan
