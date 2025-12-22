# Script to create Flutter platform folders
Write-Host "=== Creating Flutter Platform Folders ===" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is available
Write-Host "Checking Flutter installation..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Flutter not found in PATH!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please:" -ForegroundColor Yellow
        Write-Host "1. Close this PowerShell window" -ForegroundColor White
        Write-Host "2. Open a NEW PowerShell window (to refresh PATH)" -ForegroundColor White
        Write-Host "3. Navigate to: cd E:\smart_attendance" -ForegroundColor White
        Write-Host "4. Run: flutter create ." -ForegroundColor White
        exit 1
    }
    Write-Host "✅ Flutter found!" -ForegroundColor Green
    flutter --version | Select-String "Flutter"
} catch {
    Write-Host "❌ Flutter not found in PATH!" -ForegroundColor Red
    Write-Host "Please add Flutter to PATH and restart PowerShell" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Creating platform folders..." -ForegroundColor Yellow

# Create platforms
Write-Host "Running: flutter create --platforms=android,web,windows ." -ForegroundColor Cyan
flutter create --platforms=android,web,windows .

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Platform folders created successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Verifying..." -ForegroundColor Yellow
    
    if (Test-Path "android") {
        Write-Host "✅ android/ folder exists" -ForegroundColor Green
    } else {
        Write-Host "❌ android/ folder missing" -ForegroundColor Red
    }
    
    if (Test-Path "web") {
        Write-Host "✅ web/ folder exists" -ForegroundColor Green
    } else {
        Write-Host "⚠️  web/ folder missing" -ForegroundColor Yellow
    }
    
    if (Test-Path "windows") {
        Write-Host "✅ windows/ folder exists" -ForegroundColor Green
    } else {
        Write-Host "⚠️  windows/ folder missing" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Run: flutter devices" -ForegroundColor White
    Write-Host "2. Run: flutter run" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "❌ Failed to create platform folders" -ForegroundColor Red
    Write-Host "Try running manually: flutter create ." -ForegroundColor Yellow
}

