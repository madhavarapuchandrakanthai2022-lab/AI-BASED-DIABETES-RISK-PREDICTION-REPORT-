S# Setup and Run Instructions

## Complete Step-by-Step Guide

### Prerequisites Check
Before starting, ensure you have:
- ✅ Python 3.8 or higher installed
- ✅ Java 17 or higher installed
- ✅ Maven 3.6 or higher installed
- ✅ A modern web browser (Chrome, Firefox, Edge)

### Step 1: Setup Python ML Service

1. Open a terminal/command prompt
2. Navigate to the python-ml-service directory:
```bash
cd "c:\Users\chand\OneDrive\Desktop\Final Year Project\python-ml-service"
```

3. Install Python dependencies:
```bash
pip install -r requirements.txt
```

4. Train the machine learning model:
```bash
python train_model.py
```
Expected output: You should see model training progress and accuracy metrics (~75-78% accuracy)

5. Start the Flask ML service:
```bash
python app.py
```
The service will run on **http://localhost:5000**
Keep this terminal window open!

### Step 2: Setup Java Spring Boot Backend

1. Open a NEW terminal/command prompt
2. Navigate to the java-backend directory:
```bash
cd "c:\Users\chand\OneDrive\Desktop\Final Year Project\java-backend"
```

3. Build the project:
```bash
mvn clean install
```

4. Run the Spring Boot application:
```bash
mvn spring-boot:run
```
The backend will run on **http://localhost:8080**
Keep this terminal window open!

### Step 3: Run the Frontend

Option A: Simple (Double-click)
- Navigate to the `frontend` folder
- Double-click `index.html` to open in your browser

Option B: Using Python HTTP Server (Recommended)
1. Open a NEW terminal/command prompt
2. Navigate to the frontend directory:
```bash
cd "c:\Users\chand\OneDrive\Desktop\Final Year Project\frontend"
```

3. Start a local server:
```bash
python -m http.server 3000
```

4. Open your browser and go to:
```
http://localhost:3000
```

## Testing the Application

### Test Case 1: Low Risk Patient
Enter these values in the form:
- Pregnancies: 1
- Glucose: 85
- Blood Pressure: 66
- Skin Thickness: 29
- Insulin: 0
- BMI: 26.6
- Diabetes Pedigree Function: 0.351
- Age: 31

Expected Result: **Low Risk** with probability around 10-20%

### Test Case 2: High Risk Patient
Enter these values in the form:
- Pregnancies: 6
- Glucose: 148
- Blood Pressure: 72
- Skin Thickness: 35
- Insulin: 0
- BMI: 33.6
- Diabetes Pedigree Function: 0.627
- Age: 50

Expected Result: **High Risk** with probability around 70-80%

### Quick Test Button
Click the "Load Sample Data" button on the form to automatically load test data!

## Troubleshooting

### Problem: Python packages not installing
Solution:
```bash
pip install --upgrade pip
pip install -r requirements.txt --user
```

### Problem: Java/Maven not found
Solution:
- Verify Java installation: `java -version`
- Verify Maven installation: `mvn -version`
- Add Java and Maven to your system PATH

### Problem: Port already in use
Solution:
- Python service (5000): Change port in `app.py` line: `app.run(debug=True, host='0.0.0.0', port=5001)`
- Java backend (8080): Change port in `application.properties`: `server.port=8081`
- Update frontend `script.js` API_URL accordingly

### Problem: CORS errors in browser
Solution:
- Ensure you're accessing the frontend via http:// (not file://)
- Use the Python HTTP server method (Option B above)

### Problem: "Model not loaded" error
Solution:
- Make sure you ran `python train_model.py` first
- Check that `model.pkl` and `scaler.pkl` files exist in python-ml-service folder

## Verification Checklist

Before testing, verify:
- [ ] Python ML service shows "Running on http://localhost:5000"
- [ ] Java backend shows "Started DiabetesApplication"
- [ ] Frontend page loads without errors
- [ ] Browser console shows no errors (Press F12 to check)

## System Architecture Flow

1. User enters data in **Frontend** (HTML/CSS/JS)
2. Frontend sends JSON to **Java Backend** (Spring Boot) at port 8080
3. Java Backend forwards request to **Python ML Service** (Flask) at port 5000
4. Python ML Service:
   - Loads trained model
   - Makes prediction
   - Generates personalized recommendations
5. Response flows back: Python → Java → Frontend
6. Frontend displays results beautifully!

## Important Notes

- Keep all three services running simultaneously
- Don't close any terminal windows while using the application
- The ML model achieves ~75-78% accuracy on the PIMA dataset
- This is for educational purposes only - not for actual medical diagnosis

## Next Steps

After successful setup:
1. Test with sample data
2. Try your own values
3. Print the health report
4. Explore the code to understand the architecture
5. Consider adding features like:
   - Database storage (MySQL)
   - PDF report generation
   - User authentication
   - Historical tracking

## Support

If you encounter issues:
1. Check all three services are running
2. Verify ports 5000, 8080, and 3000 are available
3. Check browser console for errors (F12)
4. Review terminal logs for error messages

Enjoy your AI-powered diabetes prediction system! 🏥
