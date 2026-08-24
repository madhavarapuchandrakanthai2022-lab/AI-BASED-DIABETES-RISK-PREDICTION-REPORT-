# AI-Based Diabetes Risk Prediction System

## Project Overview
A full-stack healthcare web application that predicts diabetes risk using machine learning and provides personalized diet and lifestyle recommendations.

## Architecture
- **Frontend**: HTML, CSS, JavaScript (Responsive Web UI)
- **Backend**: Java Spring Boot REST API
- **ML Service**: Python Flask microservice with Logistic Regression model
- **Communication**: REST API with JSON

## Project Structure
```
Final Year Project/
├── python-ml-service/          # Python Flask ML microservice
│   ├── app.py                  # Flask API server
│   ├── train_model.py          # Model training script
│   ├── model.pkl               # Trained model (generated)
│   ├── scaler.pkl              # Feature scaler (generated)
│   ├── requirements.txt        # Python dependencies
│   └── diabetes.csv            # PIMA Indians dataset
│
├── java-backend/               # Spring Boot backend
│   ├── src/
│   │   └── main/
│   │       ├── java/com/healthcare/diabetes/
│   │       │   ├── DiabetesApplication.java
│   │       │   ├── controller/
│   │       │   │   └── PredictionController.java
│   │       │   ├── service/
│   │       │   │   └── PredictionService.java
│   │       │   ├── dto/
│   │       │   │   ├── PatientDataDTO.java
│   │       │   │   └── PredictionResponseDTO.java
│   │       │   └── config/
│   │       │       └── CorsConfig.java
│   │       └── resources/
│   │           └── application.properties
│   └── pom.xml
│
└── frontend/                   # Web UI
    ├── index.html              # Main page
    ├── styles.css              # Styling
    └── script.js               # Frontend logic
```

## Setup Instructions

### Prerequisites
- Python 3.8+
- Java 17+
- Maven 3.6+
- Modern web browser

### Step 1: Setup Python ML Service

```bash
cd "python-ml-service"

# Install dependencies
pip install -r requirements.txt

# Train the model
python train_model.py

# Start Flask server (runs on port 5000)
python app.py
```

### Step 2: Setup Java Spring Boot Backend

```bash
cd "java-backend"

# Build the project
mvn clean install

# Run the application (runs on port 8080)
mvn spring-boot:run
```

### Step 3: Run Frontend

Simply open `frontend/index.html` in your web browser, or use a local server:

```bash
cd frontend
python -m http.server 3000
# Then open http://localhost:3000
```

## Testing the Application

### Sample Test Data

**Low Risk Patient:**
- Pregnancies: 1
- Glucose: 85
- Blood Pressure: 66
- Skin Thickness: 29
- Insulin: 0
- BMI: 26.6
- Diabetes Pedigree Function: 0.351
- Age: 31

**High Risk Patient:**
- Pregnancies: 6
- Glucose: 148
- Blood Pressure: 72
- Skin Thickness: 35
- Insulin: 0
- BMI: 33.6
- Diabetes Pedigree Function: 0.627
- Age: 50

## API Endpoints

### Python Flask Service
- **POST** `http://localhost:5000/predict`
  - Input: Patient health metrics (JSON)
  - Output: Risk level, probability, recommendations

### Java Spring Boot Service
- **POST** `http://localhost:8080/api/predict-diabetes`
  - Input: Patient health metrics (JSON)
  - Output: Complete prediction response with recommendations

## Features
✅ Machine Learning diabetes risk prediction
✅ Personalized diet recommendations
✅ Lifestyle guidance
✅ Risk probability percentage
✅ Responsive medical-style UI
✅ Clean microservices architecture
✅ RESTful API communication
✅ Real-time predictions

## Technologies Used
- **Frontend**: HTML5, CSS3, JavaScript (ES6+)
- **Backend**: Java 17, Spring Boot 3.x, RestTemplate
- **ML Service**: Python 3.x, Flask, scikit-learn, pandas, numpy
- **Model**: Logistic Regression on PIMA Indians Diabetes Dataset

## Academic Notes
This project demonstrates:
- Microservices architecture
- Machine learning integration
- Full-stack development
- REST API design
- Healthcare application development
- Clean code practices

## License
Academic Project - Final Year
