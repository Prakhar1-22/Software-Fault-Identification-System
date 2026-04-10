@echo off
REM Intelligent Quality Analytics System - Windows Startup Script

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Start FastAPI backend in a new window
start cmd /k "title FastAPI Backend & uvicorn main:app --reload --port 8000"

REM Give the backend 3 seconds to start
timeout /t 3 /nobreak

REM Start Streamlit UI in the current window
streamlit run ui.py

REM Keep the window open if something fails
pause
