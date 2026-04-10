# Intelligent Quality Analytics System - Windows Startup Script (PowerShell)

# Activate virtual environment
& ".\venv\Scripts\Activate.ps1"

# Start FastAPI backend in a background job
$backendJob = Start-Process -NoNewWindow -FilePath "python" -ArgumentList "-m uvicorn main:app --reload --port 8000" -PassThru
Write-Host "FastAPI Backend started (PID: $($backendJob.Id))" -ForegroundColor Green

# Wait for backend to be ready
Start-Sleep -Seconds 3

# Start Streamlit UI
Write-Host "Launching Streamlit UI at http://localhost:8501..." -ForegroundColor Green
& streamlit run ui.py

# Cleanup: terminate backend job when UI closes
Stop-Process -Id $backendJob.Id -ErrorAction SilentlyContinue
Write-Host "Backend stopped." -ForegroundColor Yellow
