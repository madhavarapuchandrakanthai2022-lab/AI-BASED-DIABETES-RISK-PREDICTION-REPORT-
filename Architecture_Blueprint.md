# Architecture Blueprint & Technology Stack

## 1. System Architecture (Top to Bottom)

The application follows a modern, three-tier microservices architecture with a clear separation of concerns, designed for a full-stack AI healthcare web application.

### Tier 1: Presentation / Frontend Layer (Client-Side)
The top layer of the application, responsible for user interaction, input validation, and displaying prediction results and recommendations.
*   **Architecture Pattern:** Single Page Application (SPA) / Static Web Interface
*   **Location:** `frontend/`
*   **Components:**
    *   `index.html`: Responsive UI with a patient input form and dynamic results view.
    *   `styles.css`: Custom CSS with premium styling, gradients, animations, and glassmorphism.
    *   `script.js`: Client-side logic for form submission, API integration (AJAX/Fetch), and real-time validation.

### Tier 2: Business Logic / Backend Layer (Server-Side API)
The middle layer acts as a mediator and business logic hub. It handles incoming requests from the frontend, validates data, and orchestrates communication with the ML service.
*   **Architecture Pattern:** Layered Architecture (Controller → Service → External API)
*   **Location:** `java-backend/`
*   **Components:**
    *   **Controller Layer (`PredictionController.java`):** Exposes REST API endpoints (e.g., `POST /api/predict-diabetes`).
    *   **Service Layer (`PredictionService.java`):** Contains business logic, formats data, and communicates with the Python ML service via `RestTemplate`.
    *   **DTOs (`PatientDataDTO.java`, `PredictionResponseDTO.java`):** Data Transfer Objects for strictly typed request/response payload handling.
    *   **Security/Config (`CorsConfig.java`):** Handles Cross-Origin Resource Sharing for frontend communication.

### Tier 3: Machine Learning Service Layer (Data Processing & Prediction)
The bottom layer dedicated solely to running machine learning models, processing patient data arrays, and generating intelligent insights.
*   **Architecture Pattern:** Microservice / REST API
*   **Location:** `python-ml-service/`
*   **Components:**
    *   **Flask App (`app.py`):** RESTful server exposing the `POST /predict` endpoint.
    *   **Model Pipeline:** Uses a pre-trained serialized Logistic Regression model (`model.pkl`) and a feature scaler (`scaler.pkl`).
    *   **Recommendation Engine:** Heuristic-based logic to generate personalized diet and lifestyle plans based on the input data and predicted risk level.
    *   **Training Script (`train_model.py`):** Offline pipeline for loading data (`diabetes.csv`), scaling features, training the model, and saving the artifacts.

---

## 2. Technology Stack (Top to Bottom)

### Frontend Stack (UI/UX)
*   **Markup:** HTML5 (Semantic elements)
*   **Styling:** CSS3 (Vanilla CSS, CSS Grid, Flexbox, Custom Properties/Variables)
*   **Logic & API Integration:** Vanilla JavaScript (ES6+ Features, Fetch API)
*   **Typography:** Google Fonts (Inter)

### Backend Stack (Java Microservice)
*   **Language:** Java 17
*   **Framework:** Spring Boot 3.2.0
*   **Web Layer:** Spring Web (REST API design)
*   **HTTP Client:** RestTemplate (for internal microservice communication)
*   **Build Tool:** Maven
*   **Utilities:** Lombok (Boilerplate code reduction)

### Machine Learning & Data Stack (Python Microservice)
*   **Language:** Python 3.8+
*   **Web Framework:** Flask 3.0.0
*   **Machine Learning Library:** scikit-learn 1.3.2 (Logistic Regression Algorithm)
*   **Data Manipulation:** pandas 2.1.4
*   **Numerical Computing:** numpy 1.26.2
*   **Model Serialization:** joblib 1.3.2

---

## 3. Data Flow Blueprint

The system data flow is strictly sequential from the frontend down to the ML service and back up:

1.  **User Input:** User enters 8 health parameters (e.g., Glucose, BMI, Age) on the **Frontend** and clicks "Predict Risk".
2.  **Frontend Request:** `script.js` constructs a JSON payload and sends an HTTP POST request to the **Java Backend** (`http://localhost:8080/api/predict-diabetes`).
3.  **Backend Processing:** The Java Controller receives the DTO. The Service layer serializes it and forwards it as an HTTP POST request to the **Python ML Service** (`http://localhost:5000/predict`).
4.  **ML Inference:** The Flask app receives the data, extracts the 8 features, applies the `scaler.pkl` to normalize them, and feeds them into the `model.pkl` to calculate the probability.
5.  **Insight Generation:** Based on the model's output (Risk Level: High/Low), the Python service dynamically generates targeted diet and lifestyle recommendations.
6.  **Response Chain:** The Python service returns a comprehensive JSON response to the Java Backend, which then passes it back to the Frontend.
7.  **UI Rendering:** The Frontend updates the DOM to display the Risk Level, Probability percentage, and the customized recommendation lists.
