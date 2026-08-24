# Test the complete system
# This script helps verify all components are working

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Diabetes Prediction System Test" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Check Python ML Service
Write-Host "Test 1: Checking Python ML Service..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/" -Method Get
    Write-Host "✓ Python ML Service is running!" -ForegroundColor Green
    Write-Host "  Status: $($response.status)" -ForegroundColor Gray
} catch {
    Write-Host "✗ Python ML Service not responding" -ForegroundColor Red
    Write-Host "  Make sure to run: python app.py" -ForegroundColor Gray
}
Write-Host ""

# Test 2: Check Java Backend
Write-Host "Test 2: Checking Java Spring Boot Backend..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/health" -Method Get
    Write-Host "✓ Java Backend is running!" -ForegroundColor Green
    Write-Host "  Response: $response" -ForegroundColor Gray
} catch {
    Write-Host "✗ Java Backend not responding" -ForegroundColor Red
    Write-Host "  Make sure to run: mvn spring-boot:run" -ForegroundColor Gray
}
Write-Host ""

# Test 3: Make a prediction
Write-Host "Test 3: Testing Prediction API..." -ForegroundColor Yellow
$testData = @{
    pregnancies = 1
    glucose = 85
    bloodPressure = 66
    skinThickness = 29
    insulin = 0
    bmi = 26.6
    diabetesPedigreeFunction = 0.351
    age = 31
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/predict-diabetes" -Method Post -Body $testData -ContentType "application/json"
    Write-Host "✓ Prediction API working!" -ForegroundColor Green
    Write-Host "  Risk Level: $($response.riskLevel)" -ForegroundColor Gray
    Write-Host "  Probability: $($response.probability)%" -ForegroundColor Gray
} catch {
    Write-Host "✗ Prediction API failed" -ForegroundColor Red
    Write-Host "  Error: $_" -ForegroundColor Gray
}
Write-Host ""

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Test Complete!" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "If all tests passed, open frontend/index.html in your browser!" -ForegroundColor Green
