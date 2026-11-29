# PowerShell script to launch IndexPilot Demo environment
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process -Force

$ProjectRoot = Resolve-Path "$PSScriptRoot\.."

Write-Host "Starting IndexPilot Backend on http://127.0.0.1:8000..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$ProjectRoot'; uv run uvicorn indexpilot.main:app --host 127.0.0.1 --port 8000"

Start-Sleep -Seconds 2

Write-Host "Starting IndexPilot Frontend on http://127.0.0.1:5173..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$ProjectRoot\frontend'; npm run dev"

Start-Sleep -Seconds 2

Write-Host "Opening Dashboard in browser..." -ForegroundColor Green
Start-Process "http://127.0.0.1:5173"

Write-Host "`nIndexPilot is running!" -ForegroundColor Green
Write-Host "API docs: http://127.0.0.1:8000/docs"
Write-Host "Dashboard: http://127.0.0.1:5173"
