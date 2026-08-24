# Project Documentation

## AI-Based Diabetes Risk Prediction with Personalized Diet and Lifestyle Recommendation System

### Project Overview
This is a complete full-stack healthcare web application that uses machine learning to predict diabetes risk and provides personalized health recommendations. The system demonstrates modern microservices architecture with clear separation of concerns.

---

## Technical Architecture

### 1. Frontend Layer (HTML/CSS/JavaScript)
**Location:** `frontend/`

**Components:**
- `index.html` - Responsive medical-style UI with patient input form and results display
- `styles.css` - Premium styling with gradients, animations, and glassmorphism effects
- `script.js` - API integration and dynamic content rendering

**Features:**
- Clean, professional medical interface
- Responsive design (mobile, tablet, desktop)
- Real-time form validation
- Sample data loading for quick testing
- Print-friendly results page
- Smooth animations and transitions

**Technology Stack:**
- HTML5 with semantic markup
- CSS3 with modern features (Grid, Flexbox, Custom Properties)
- Vanilla JavaScript (ES6+)
- Google Fonts (Inter)

---

### 2. Backend Layer (Java Spring Boot)
**Location:** `java-backend/`

**Architecture Pattern:** Layered Architecture
```
Controller Layer → Service Layer → External ML Service
```

**Components:**
- **DiabetesApplication.java** - Main Spring Boot application entry point
- **PredictionController.java** - REST API endpoint handler
- **PredictionService.java** - Business logic and ML service communication
- **PatientDataDTO.java** - Input data transfer object
- **PredictionResponseDTO.java** - Response data transfer object
- **CorsConfig.java** - Cross-origin resource sharing configuration
- **application.properties** - Application configuration

**API Endpoints:**
- `POST /api/predict-diabetes` - Main prediction endpoint
- `GET /api/health` - Health check endpoint

**Technology Stack:**
- Java 17
- Spring Boot 3.2.0
- Spring Web (REST API)
- RestTemplate (HTTP client)
- Maven (Build tool)
- Lombok (Code generation)

**Design Patterns:**
- Dependency Injection
- Data Transfer Object (DTO)
- Service Layer Pattern
- RESTful API Design

---

### 3. ML Service Layer (Python Flask)
**Location:** `python-ml-service/`

**Components:**
- **train_model.py** - Model training script with evaluation metrics
- **app.py** - Flask REST API server
- **model.pkl** - Serialized Logistic Regression model (generated)
- **scaler.pkl** - Feature scaler for normalization (generated)
- **diabetes.csv** - PIMA Indians Diabetes Dataset (768 samples)

**Machine Learning Pipeline:**
1. Data Loading & Preprocessing
2. Feature Scaling (StandardScaler)
3. Train-Test Split (80-20)
4. Model Training (Logistic Regression)
5. Model Evaluation
6. Model Serialization

**API Endpoints:**
- `POST /predict` - Diabetes risk prediction
- `GET /` - Service status
- `GET /health` - Detailed health check

**Prediction Output:**
- Risk Level (High/Low)
- Probability Percentage
- Personalized Diet Recommendations (7-8 items)
- Lifestyle Recommendations (7-8 items)
- Health Improvement Timeline

**Technology Stack:**
- Python 3.8+
- Flask 3.0.0 (Web framework)
- scikit-learn 1.3.2 (Machine learning)
- pandas 2.1.4 (Data manipulation)
- numpy 1.26.2 (Numerical computing)
- joblib 1.3.2 (Model serialization)

**ML Algorithm:** Logistic Regression
- **Accuracy:** ~75-78% on PIMA dataset
- **Features:** 8 input parameters
- **Training Data:** 768 patient records
- **Solver:** LBFGS
- **Max Iterations:** 1000

---

## Data Flow

```
┌─────────────┐
│   Frontend  │
│ (Port 3000) │
└──────┬──────┘
       │ HTTP POST (JSON)
       ↓
┌─────────────────┐
│  Java Backend   │
│   (Port 8080)   │
│                 │
│  - Validation   │
│  - Routing      │
└────────┬────────┘
         │ HTTP POST (JSON)
         ↓
┌──────────────────┐
│  Python ML API   │
│   (Port 5000)    │
│                  │
│  - Load Model    │
│  - Predict       │
│  - Generate Recs │
└────────┬─────────┘
         │ JSON Response
         ↓
    (Response flows back)
```

---

## Input Features (8 Parameters)

1. **Pregnancies** (Integer)
   - Number of times pregnant
   - Range: 0-20

2. **Glucose** (Float)
   - Plasma glucose concentration (mg/dL)
   - Range: 0-300
   - Normal: 70-100 (fasting)

3. **Blood Pressure** (Float)
   - Diastolic blood pressure (mm Hg)
   - Range: 0-200
   - Normal: 60-80

4. **Skin Thickness** (Float)
   - Triceps skin fold thickness (mm)
   - Range: 0-100

5. **Insulin** (Float)
   - 2-Hour serum insulin (μU/mL)
   - Range: 0-900

6. **BMI** (Float)
   - Body Mass Index (kg/m²)
   - Range: 0-70
   - Normal: 18.5-24.9

7. **Diabetes Pedigree Function** (Float)
   - Genetic likelihood score
   - Range: 0-3
   - Higher = stronger family history

8. **Age** (Integer)
   - Patient age in years
   - Range: 1-120

---

## Output Structure

```json
{
  "success": true,
  "riskLevel": "Low" | "High",
  "probability": 23.45,
  "dietRecommendations": [
    "🥗 Focus on low glycemic index foods...",
    "🥦 Increase fiber intake...",
    ...
  ],
  "lifestyleRecommendations": [
    "🏃‍♂️ Exercise: 30-45 minutes...",
    "💤 Sleep: 7-8 hours...",
    ...
  ],
  "timelineMessage": "With consistent adherence...",
  "patientData": {
    "glucose": 85,
    "bmi": 26.6,
    "age": 31
  }
}
```

---

## Recommendation Engine

### Diet Recommendations Logic
- **High Risk:**
  - Low glycemic index foods
  - High fiber intake
  - Lean proteins
  - Healthy fats
  - Avoid refined sugars
  - Special considerations for high glucose (>140)
  - Special considerations for obesity (BMI >30)

- **Low Risk:**
  - Balanced diet maintenance
  - Whole grains
  - Variety of proteins
  - Healthy snacks
  - Preventive eating habits

### Lifestyle Recommendations Logic
- **High Risk:**
  - Intensive exercise regimen
  - Sleep optimization
  - Stress management
  - Regular monitoring
  - Frequent medical checkups
  - Weight management (if BMI >30)
  - Enhanced screening (if age >45)

- **Low Risk:**
  - Maintenance exercise
  - Good sleep hygiene
  - Stress management
  - Weight maintenance
  - Annual checkups
  - Preventive care

---

## Security & Best Practices

### Frontend
- Input validation
- XSS prevention
- HTTPS ready
- Error handling

### Backend
- CORS configuration
- Input validation
- Exception handling
- Logging
- RESTful design

### ML Service
- Model versioning
- Error handling
- Input validation
- Logging
- Scalable architecture

---

## Performance Metrics

### Model Performance
- **Accuracy:** 75-78%
- **Training Time:** ~1-2 seconds
- **Prediction Time:** <100ms

### API Performance
- **Python ML Service:** <200ms response time
- **Java Backend:** <100ms processing time
- **Total End-to-End:** <500ms

---

## Future Enhancements

### Phase 2 Features
1. **Database Integration**
   - MySQL for patient history
   - Prediction logging
   - User accounts

2. **PDF Report Generation**
   - Downloadable health reports
   - Professional formatting
   - Charts and graphs

3. **Advanced ML Features**
   - Model comparison (Random Forest, SVM)
   - Feature importance visualization
   - Confidence intervals

4. **User Features**
   - Authentication & Authorization
   - Patient dashboard
   - Historical trend analysis
   - Progress tracking

5. **Enhanced Recommendations**
   - Specific meal plans
   - Exercise routines
   - Medication reminders
   - Doctor appointment scheduling

---

## Academic Value

This project demonstrates:
- ✅ Full-stack development
- ✅ Microservices architecture
- ✅ Machine learning integration
- ✅ RESTful API design
- ✅ Clean code practices
- ✅ Layered architecture
- ✅ Healthcare application development
- ✅ Real-world problem solving

---

## Deployment Considerations

### Local Development
- Python ML Service: Port 5000
- Java Backend: Port 8080
- Frontend: Port 3000 or file://

### Production Deployment
- **Frontend:** Static hosting (Netlify, Vercel, GitHub Pages)
- **Java Backend:** Cloud platforms (AWS, Azure, Heroku)
- **Python ML Service:** Docker container, AWS Lambda
- **Database:** MySQL, PostgreSQL
- **Reverse Proxy:** Nginx
- **SSL:** Let's Encrypt

---

## Testing Strategy

### Unit Testing
- Java: JUnit tests for services
- Python: pytest for ML functions

### Integration Testing
- API endpoint testing
- End-to-end flow testing

### Manual Testing
- Sample data validation
- UI/UX testing
- Cross-browser testing

---

## Ethical Considerations

⚠️ **Important Disclaimers:**
- This is an educational project
- Not a substitute for professional medical advice
- Predictions are probabilistic, not definitive
- Always consult healthcare professionals
- HIPAA compliance required for real deployment
- Patient data privacy is critical

---

## License & Usage
This project is developed for academic purposes as a final-year project. It demonstrates technical skills in full-stack development and machine learning integration.

**Author:** Healthcare Development Team  
**Version:** 1.0.0  
**Last Updated:** February 2026

---

## References

1. **PIMA Indians Diabetes Dataset**
   - Source: UCI Machine Learning Repository
   - 768 patient records
   - 8 features + 1 target variable

2. **Technologies**
   - Spring Boot Documentation
   - Flask Documentation
   - scikit-learn Documentation
   - MDN Web Docs

3. **Medical Guidelines**
   - American Diabetes Association
   - WHO Diabetes Guidelines
   - CDC Diabetes Prevention Program

---

## Support & Contact

For questions or issues:
1. Check SETUP_GUIDE.md
2. Review README.md
3. Check terminal logs
4. Verify all services are running

**Happy Coding! 🚀**
