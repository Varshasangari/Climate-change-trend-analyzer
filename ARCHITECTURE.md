# Climate Change Trend Analyzer - Architecture Overview

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    Climate Change Trend Analyzer                 │
│              Varsha Sangari N K (927623BAD120)                   │
└─────────────────────────────────────────────────────────────────┘

┌───────────────────────────────────────────────────────────────────┐
│                        FRONTEND LAYER                              │
├───────────────────────────────────────────────────────────────────┤
│                                                                    │
│  ┌──────────────────┐  ┌──────────────────┐  ┌────────────────┐ │
│  │   index.html     │  │   styles.css     │  │    app.js      │ │
│  │                  │  │                  │  │                │ │
│  │  - UI Layout     │  │  - Styling       │  │  - API Calls   │ │
│  │  - Spark UI      │  │  - Responsive    │  │  - Real-time   │ │
│  │    Integration   │  │    Design        │  │    Updates     │ │
│  └──────────────────┘  └──────────────────┘  └────────────────┘ │
│                                                                    │
└────────────────────────────┬──────────────────────────────────────┘
                             │
                   REST API (JSON)
                             │
┌────────────────────────────▼──────────────────────────────────────┐
│                        BACKEND LAYER                               │
├───────────────────────────────────────────────────────────────────┤
│                                                                    │
│  ┌──────────────────────────────────────────────────────────────┐ │
│  │            WebBackendServer.scala                             │ │
│  │                                                               │ │
│  │  REST API Endpoints (Akka HTTP):                             │ │
│  │  • /api/health       - Health check                          │ │
│  │  • /api/spark-ui     - Get Spark UI URL                      │ │
│  │  • /api/status       - Spark session status                  │ │
│  │  • /api/analyze      - Run climate analysis                  │ │
│  │  • /api/jobs         - Get active jobs                       │ │
│  └──────────────────────────────────────────────────────────────┘ │
│                                                                    │
└────────────────────────────┬──────────────────────────────────────┘
                             │
                    Spark Session
                             │
┌────────────────────────────▼──────────────────────────────────────┐
│                     SPARK PROCESSING LAYER                         │
├───────────────────────────────────────────────────────────────────┤
│                                                                    │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │       ClimateDataProcessor.scala                            │  │
│  │                                                             │  │
│  │  • loadClimateData()      - Load CSV with schema           │  │
│  │  • cleanData()            - Data validation & cleaning     │  │
│  │  • aggregateYearlyData()  - Group by year/region           │  │
│  │  • calculateTrends()      - Compute YoY changes            │  │
│  │  • getGlobalStatistics()  - Global climate metrics         │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                    │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │       ClimateMLPipeline.scala                               │  │
│  │                                                             │  │
│  │  • prepareFeaturesForML()             - Feature engineering │  │
│  │  • trainTemperaturePredictionModel()  - Temperature ML     │  │
│  │  • trainSeaLevelPredictionModel()     - Sea level ML       │  │
│  │  • makeFuturePredictions()            - Future forecasts   │  │
│  │  • generatePredictionReport()         - Analysis report    │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                    │
└────────────────────────────┬──────────────────────────────────────┘
                             │
                        Spark UI
                   (http://localhost:4040)
                             │
┌────────────────────────────▼──────────────────────────────────────┐
│                     MONITORING & VISUALIZATION                     │
├───────────────────────────────────────────────────────────────────┤
│                                                                    │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │   Jobs Tab   │  │  Stages Tab  │  │ Storage Tab  │           │
│  │              │  │              │  │              │           │
│  │  - Job List  │  │  - Stage DAG │  │  - RDD Cache │           │
│  │  - Duration  │  │  - Tasks     │  │  - Memory    │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
│                                                                    │
│  ┌──────────────┐  ┌──────────────┐                              │
│  │ Executors    │  │ Environment  │                              │
│  │              │  │              │                              │
│  │  - Resources │  │  - Config    │                              │
│  │  - Metrics   │  │  - Classpath │                              │
│  └──────────────┘  └──────────────┘                              │
│                                                                    │
└───────────────────────────────────────────────────────────────────┘


┌────────────────────────────────────────────────────────────────────┐
│                           DATA LAYER                                │
├────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  Input: climate_data.csv                                           │
│  ┌────────────────────────────────────────────────────────────┐    │
│  │ Fields:                                                     │    │
│  │  - year          (Integer)   - Year of measurement         │    │
│  │  - month         (Integer)   - Month (1-12)                │    │
│  │  - temperature   (Double)    - Temperature in °C           │    │
│  │  - co2_level     (Double)    - CO₂ in ppm                  │    │
│  │  - sea_level     (Double)    - Sea level in mm             │    │
│  │  - precipitation (Double)    - Precipitation in mm         │    │
│  │  - region        (String)    - Geographic region           │    │
│  └────────────────────────────────────────────────────────────┘    │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

## Data Flow

```
CSV Data → Load → Clean → Aggregate → Analyze Trends
                                           ↓
                                    ML Pipeline
                                           ↓
                              ┌────────────┴────────────┐
                              ↓                         ↓
                    Temperature Model          Sea Level Model
                              ↓                         ↓
                              └────────────┬────────────┘
                                           ↓
                                    Predictions
                                           ↓
                                   Generate Report
                                           ↓
                                    REST API Response
                                           ↓
                                   Frontend Display
```

## Technology Stack

```
┌─────────────────────────────────────────────────────────┐
│                   Technology Layers                      │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  Frontend:                                              │
│  └─ HTML5, CSS3, JavaScript (ES6+)                      │
│                                                          │
│  Backend Framework:                                     │
│  └─ Akka HTTP 10.5.0                                    │
│     └─ Akka Streams 2.8.0                               │
│                                                          │
│  Big Data Processing:                                   │
│  └─ Apache Spark 3.5.0                                  │
│     ├─ Spark Core (RDD, DataFrame)                      │
│     ├─ Spark SQL (Structured data processing)           │
│     └─ Spark MLlib (Machine Learning)                   │
│                                                          │
│  Programming Language:                                  │
│  └─ Scala 2.12.18                                       │
│                                                          │
│  Build Tool:                                            │
│  └─ SBT 1.9.7                                           │
│                                                          │
│  Logging:                                               │
│  └─ Logback 1.4.11                                      │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

## ML Pipeline Architecture

```
┌───────────────────────────────────────────────────────────────┐
│                  Machine Learning Pipeline                     │
├───────────────────────────────────────────────────────────────┤
│                                                                │
│  Input Data (DataFrame)                                       │
│       ↓                                                        │
│  [StringIndexer]  ← Index categorical features (region)       │
│       ↓                                                        │
│  [VectorAssembler] ← Combine features into vector             │
│       ↓                                                        │
│  Feature Vector: [year, month, region_idx, co2_level]         │
│       ↓                                                        │
│  ┌─────────────────────┬─────────────────────┐                │
│  ↓                     ↓                     ↓                │
│  Linear Regression     Linear Regression     Future           │
│  (Temperature)         (Sea Level)           Predictions       │
│       ↓                     ↓                     ↓            │
│  [Train/Test Split: 80/20]                                    │
│       ↓                     ↓                                  │
│  Model Evaluation    Model Evaluation                         │
│  (RMSE)             (RMSE)                                     │
│       ↓                     ↓                                  │
│  Predictions         Predictions                              │
│       ↓                     ↓                                  │
│       └─────────────────────┴──────────────┐                  │
│                                            ↓                  │
│                                   Prediction Report           │
│                                            ↓                  │
│                                      JSON Response            │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

## API Request/Response Flow

```
User Browser → Click "Run Analysis"
      ↓
JavaScript (app.js)
      ↓
POST /api/analyze
      ↓
WebBackendServer
      ↓
Initialize Spark Session
      ↓
Load CSV Data
      ↓
Data Cleaning & Transformation
      ↓
Aggregation & Trend Analysis
      ↓
ML Model Training
      ↓
Generate Predictions
      ↓
Create JSON Response
      ↓
Return to Frontend
      ↓
Display Results
      ↓
User sees:
  • Global statistics
  • ML predictions
  • Trend analysis
```

## Ports and Services

```
┌──────────────────────────────────────────┐
│  Port 8080 - Web Backend Server          │
│  • REST API                               │
│  • Static file serving                    │
│  • Frontend hosting                       │
└──────────────────────────────────────────┘

┌──────────────────────────────────────────┐
│  Port 4040 - Spark UI                    │
│  • Job monitoring                         │
│  • Stage execution details                │
│  • Storage and memory metrics             │
│  • Executor information                   │
└──────────────────────────────────────────┘
```

## Key Features Integration

1. **Backend ↔ Spark UI Connection:**
   - Spark Session created in WebBackendServer
   - Spark UI automatically starts on session initialization
   - Backend provides Spark UI URL via `/api/spark-ui` endpoint
   - Frontend opens Spark UI in new tab for monitoring

2. **Real-time Monitoring:**
   - Frontend polls `/api/status` for Spark session status
   - `/api/jobs` endpoint returns active Spark jobs
   - Spark UI shows real-time job execution progress

3. **Data Processing Flow:**
   - CSV → Spark DataFrame → Transformations → ML Pipeline → Predictions
   - All processing visible in Spark UI (Jobs, Stages, Tasks)

## Project Structure

```
varsha project/
├── build.sbt                    # Project dependencies
├── project/
│   ├── build.properties         # SBT version
│   └── plugins.sbt              # SBT plugins
├── src/main/
│   ├── scala/com/climate/analyzer/
│   │   ├── ClimateDataProcessor.scala
│   │   ├── ClimateMLPipeline.scala
│   │   └── WebBackendServer.scala
│   └── resources/
│       ├── application.conf     # Configuration
│       ├── logback.xml          # Logging
│       └── web/
│           ├── index.html
│           ├── styles.css
│           └── app.js
├── data/
│   └── climate_data.csv         # Sample dataset
├── run.bat / run.sh             # Run scripts
└── README.md                    # Documentation
```

---

**Author:** Varsha Sangari N K  
**Registration Number:** 927623BAD120  
**Project:** Climate Change Trend Analyzer  
**Technologies:** Apache Spark, Scala, Spark ML, Akka HTTP
