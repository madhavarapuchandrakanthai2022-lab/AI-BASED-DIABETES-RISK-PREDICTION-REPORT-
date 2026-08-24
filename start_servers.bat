@echo off
echo =======================================================
echo Starting Diabetes Prediction System
echo =======================================================
echo.

echo Starting Python ML Service (Port 5000)...
cd "python-ml-service"
start cmd /k "call ..\.venv\Scripts\activate.bat && pip install -r requirements.txt && python app.py || echo Failed to start Python service! && pause"
cd ..
echo Python ML Service started in a new window!
echo.

echo Starting Java Backend (Port 8080)...
cd "java-backend"
start cmd /k "..\apache-maven-3.9.6\bin\mvn.cmd spring-boot:run"
cd ..
echo Java Backend started in a new window!
echo.

echo =======================================================
echo Both servers are starting up.
echo Wait 10-15 seconds for the Java backend to fully load.
echo Then, you can open frontend/index.html in your browser!
echo =======================================================
pause
