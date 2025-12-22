# Flutter Setup Helper Script
# This script helps set up the Flutter environment

Write-Host "=== Flutter Setup Helper ===" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is installed
Write-Host "Checking Flutter installation..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Flutter is installed!" -ForegroundColor Green
        flutter --version | Select-String "Flutter"
    } else {
        Write-Host "❌ Flutter is not installed or not in PATH" -ForegroundColor Red
        Write-Host ""
        Write-Host "Please install Flutter:" -ForegroundColor Yellow
        Write-Host "1. Download from: https://flutter.dev/docs/get-started/install/windows" -ForegroundColor White
        Write-Host "2. Extract to C:\src\flutter" -ForegroundColor White
        Write-Host "3. Add C:\src\flutter\bin to your PATH" -ForegroundColor White
        Write-Host "4. Restart PowerShell and run this script again" -ForegroundColor White
        exit 1
    }
} catch {
    Write-Host "❌ Flutter is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Flutter first (see instructions above)" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Checking Flutter doctor..." -ForegroundColor Yellow
flutter doctor

Write-Host ""
Write-Host "Creating .env file..." -ForegroundColor Yellow

# Get local IP address
$localIP = Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.IPAddress -like "192.168.*" -or 
    $_.IPAddress -like "10.*" -or
    $_.IPAddress -like "172.16.*"
} | Select-Object -First 1 -ExpandProperty IPAddress

if (-not $localIP) {
    $localIP = "10.0.2.2"  # Default for Android emulator
}

$envContent = @"
BACKEND_BASE=http://10.0.2.2:5000
"@


BACKEND_BASE=http://0.0.0.0:5000

if (Test-Path ".env") {
    Write-Host "⚠️  .env file already exists" -ForegroundColor Yellow
    $overwrite = Read-Host "Overwrite? (y/n)"
    if ($overwrite -ne "y") {
        Write-Host "Skipping .env file creation" -ForegroundColor Yellow
    } else {
        $envContent | Out-File -FilePath ".env" -Encoding utf8
        Write-Host "✅ .env file created/updated" -ForegroundColor Green
    }
} else {
    $envContent | Out-File -FilePath ".env" -Encoding utf8
    Write-Host "✅ .env file created" -ForegroundColor Green
}

Write-Host ""
Write-Host "Installing Flutter dependencies..." -ForegroundColor Yellow
flutter pub get

Write-Host ""
Write-Host "=== Setup Complete! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Make sure backend is running: py app.py" -ForegroundColor White
Write-Host "2. Start Android emulator or connect a device" -ForegroundColor White
Write-Host "3. Run: flutter run --no-pub" -ForegroundColor White
Write-Host ""
Write-Host "Note: If using a physical device, update .env with your computer's IP: http://$localIP:5000" -ForegroundColor Yellow
Write-Host "Note: Packages are downloaded only when you run 'flutter pub get'. Use --no-pub to prevent automatic downloads during run." -ForegroundColor Yellow

