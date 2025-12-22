# Flutter Installation Helper Script
# This script helps download and set up Flutter

Write-Host "=== Flutter Installation Helper ===" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is already installed
Write-Host "Checking if Flutter is already installed..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Flutter is already installed!" -ForegroundColor Green
        flutter --version | Select-String "Flutter"
        Write-Host ""
        Write-Host "Run '.\setup_flutter.ps1' to configure the project" -ForegroundColor Cyan
        exit 0
    }
} catch {
    Write-Host "Flutter not found. Proceeding with installation guide..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Installation Options ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Flutter needs to be installed manually. Here are your options:" -ForegroundColor Yellow
Write-Host ""
Write-Host "OPTION 1: Manual Download (Recommended)" -ForegroundColor Green
Write-Host "1. Visit: https://docs.flutter.dev/get-started/install/windows" -ForegroundColor White
Write-Host "2. Download Flutter SDK ZIP file" -ForegroundColor White
Write-Host "3. Extract to C:\src\flutter (or C:\flutter)" -ForegroundColor White
Write-Host "4. Add C:\src\flutter\bin to your PATH" -ForegroundColor White
Write-Host "5. Restart PowerShell and run: flutter doctor" -ForegroundColor White
Write-Host ""
Write-Host "OPTION 2: Using Git (if Git is installed)" -ForegroundColor Green
Write-Host "Run these commands:" -ForegroundColor White
Write-Host "  cd C:\src" -ForegroundColor Gray
Write-Host "  git clone https://github.com/flutter/flutter.git -b stable" -ForegroundColor Gray
Write-Host "  # Then add C:\src\flutter\bin to PATH" -ForegroundColor Gray
Write-Host ""

# Check if Git is installed
Write-Host "Checking for Git..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Git is installed!" -ForegroundColor Green
        Write-Host ""
        Write-Host "You can use Git to clone Flutter:" -ForegroundColor Cyan
        Write-Host "  cd C:\src" -ForegroundColor White
        Write-Host "  git clone https://github.com/flutter/flutter.git -b stable" -ForegroundColor White
        Write-Host ""
        $useGit = Read-Host "Do you want to clone Flutter using Git now? (y/n)"
        if ($useGit -eq "y") {
            $installPath = Read-Host "Enter installation path (default: C:\src)"
            if ([string]::IsNullOrWhiteSpace($installPath)) {
                $installPath = "C:\src"
            }
            
            if (-not (Test-Path $installPath)) {
                New-Item -ItemType Directory -Path $installPath -Force | Out-Null
                Write-Host "Created directory: $installPath" -ForegroundColor Green
            }
            
            Write-Host "Cloning Flutter to $installPath\flutter..." -ForegroundColor Yellow
            Set-Location $installPath
            git clone https://github.com/flutter/flutter.git -b stable
            
            if (Test-Path "$installPath\flutter\bin\flutter.bat") {
                Write-Host "✅ Flutter cloned successfully!" -ForegroundColor Green
                Write-Host ""
                Write-Host "IMPORTANT: Add Flutter to PATH" -ForegroundColor Yellow
                Write-Host "1. Press Win+X and select 'System'" -ForegroundColor White
                Write-Host "2. Click 'Advanced system settings'" -ForegroundColor White
                Write-Host "3. Click 'Environment Variables'" -ForegroundColor White
                Write-Host "4. Under 'User variables', edit 'Path'" -ForegroundColor White
                Write-Host "5. Add: $installPath\flutter\bin" -ForegroundColor White
                Write-Host "6. Restart PowerShell" -ForegroundColor White
                Write-Host ""
                Write-Host "After adding to PATH, run: flutter doctor" -ForegroundColor Cyan
            } else {
                Write-Host "❌ Cloning failed. Please try manual installation." -ForegroundColor Red
            }
        }
    } else {
        Write-Host "⚠️  Git is not installed" -ForegroundColor Yellow
        Write-Host "Download Git from: https://git-scm.com/download/win" -ForegroundColor White
    }
} catch {
    Write-Host "⚠️  Git is not installed" -ForegroundColor Yellow
    Write-Host "Download Git from: https://git-scm.com/download/win" -ForegroundColor White
}

Write-Host ""
Write-Host "=== Additional Requirements ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "After installing Flutter, you'll also need:" -ForegroundColor Yellow
Write-Host "1. Android Studio (for Android development)" -ForegroundColor White
Write-Host "   Download: https://developer.android.com/studio" -ForegroundColor Gray
Write-Host "2. Android SDK (installed through Android Studio)" -ForegroundColor White
Write-Host ""
Write-Host "Then run:" -ForegroundColor Cyan
Write-Host "  flutter doctor              # Check setup" -ForegroundColor White
Write-Host "  flutter doctor --android-licenses  # Accept licenses" -ForegroundColor White
Write-Host "  .\setup_flutter.ps1         # Configure project" -ForegroundColor White
Write-Host ""

# Open browser to Flutter download page
$openBrowser = Read-Host "Open Flutter installation page in browser? (y/n)"
if ($openBrowser -eq "y") {
    Start-Process "https://docs.flutter.dev/get-started/install/windows"
}

Write-Host ""
Write-Host "For detailed instructions, see: INSTALL_FLUTTER.md" -ForegroundColor Cyan


