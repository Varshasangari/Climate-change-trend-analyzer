# Climate Change Trend Analyzer - Demo Guide

**Project by:** Varsha Sangari N K (927623BAD120)

## 📋 Complete Demo Walkthrough

This guide provides step-by-step instructions for demonstrating the Climate Change Trend Analyzer project.

---

## 🎬 Part 1: Project Setup Demo (5 minutes)

### Step 1: Show Project Structure
```bash
cd "c:\Users\varsh\OneDrive\Desktop\varsha project"
dir /B
```

**Point out:**
- ✅ Scala source files in `src/main/scala/com/climate/analyzer/`
- ✅ Web frontend in `src/main/resources/web/`
- ✅ Sample climate data in `data/climate_data.csv`
- ✅ Build configuration in `build.sbt`
- ✅ Documentation files (README.md, QUICKSTART.md, ARCHITECTURE.md)

### Step 2: Show the Data
```bash
type data\climate_data.csv
```

**Explain:**
- Historical climate data from 1990-2023
- Multiple regions (North America, Europe, Asia, Africa, South America, Oceania)
- Key metrics: Temperature, CO₂ levels, Sea levels, Precipitation

### Step 3: Compile the Project
```bash
sbt compile
```

**What happens:**
- SBT downloads all dependencies (Spark, Akka, etc.)
- Compiles Scala source code
- Shows successful compilation

---

## 🎬 Part 2: Backend & Spark Integration Demo (10 minutes)

### Step 1: Start the Backend Server
```bash
run.bat
```
**OR**
```bash
sbt "runMain com.climate.analyzer.WebBackendServer"
```

**Point out in the console:**
1. ✅ Spark session initialization message
2. ✅ "Server online at http://localhost:8080/"
3. ✅ "Spark UI available at: http://localhost:4040"

### Step 2: Open Spark UI
- Open browser: `http://localhost:4040`

**Show the following tabs:**

#### **Jobs Tab:**
- Currently empty (no jobs run yet)
- This will show all Spark jobs after running analysis

#### **Stages Tab:**
- Shows breakdown of jobs into stages
- Task execution details

#### **Storage Tab:**
- Shows cached RDDs/DataFrames
- Memory usage

#### **Environment Tab:**
- Spark configuration
- System properties
- Classpath entries

#### **Executors Tab:**
- Executor information
- Resource usage

**Explain:** This UI allows real-time monitoring of all Spark operations!

---

## 🎬 Part 3: Web Interface Demo (15 minutes)

### Step 1: Open the Web Application
- Open browser: `http://localhost:8080`

**Show the interface:**
- Header with project title and your name
- Spark UI integration section
- Analysis controls
- Results display area

### Step 2: Check Spark Status
1. Click "Check Spark Status" button
2. **Show the status update:**
   - Spark Status: Active ✓
   - Spark UI URL: http://localhost:4040
   - Application ID: (shown)

### Step 3: View Spark UI from Web Interface
1. Click "Open Spark UI" button
2. **Show:** New tab opens with Spark UI
3. **Explain:** This demonstrates backend-to-Spark UI connection

### Step 4: Run Climate Analysis
1. Click "Run Climate Analysis" button
2. **Show the loading indicator:**
   - Spinner animation
   - Message: "Processing climate data... Check Spark UI for real-time progress"

3. **Immediately switch to Spark UI tab**
4. **Show in real-time:**
   - New jobs appearing in Jobs tab
   - Stages executing
   - Tasks being processed
   - Progress bars

5. **Switch back to main interface**
6. **Show the results:**
   - Global Climate Statistics cards
   - Average Temperature
   - Average CO₂ Level
   - Average Sea Level
   - ML Predictions section
   - Trend analysis

### Step 5: View Active Jobs
1. Click "View Active Jobs"
2. **Show:**
   - Job ID
   - Job name: "Climate Change Analysis"
   - Status: RUNNING
   - Spark UI link

---

## 🎬 Part 4: Code Walkthrough (10 minutes)

### Show Key Scala Files:

#### **1. ClimateDataProcessor.scala**
```scala
// Show key functions:
- loadClimateData()      → Loading CSV with schema
- cleanData()            → Data validation
- aggregateYearlyData()  → Grouping and aggregation
- calculateTrends()      → Trend computation
```

**Explain:** This demonstrates Spark SQL operations and DataFrame transformations.

#### **2. ClimateMLPipeline.scala**
```scala
// Show ML pipeline:
- prepareFeaturesForML()             → Feature engineering
- trainTemperaturePredictionModel()  → ML model training
- trainSeaLevelPredictionModel()     → Second ML model
- generatePredictionReport()         → Results generation
```

**Explain:** This demonstrates Spark MLlib for machine learning.

#### **3. WebBackendServer.scala**
```scala
// Show key parts:
- REST API endpoints
- Spark session initialization
- Connection to Spark UI
- Data processing orchestration
```

**Explain:** This shows Akka HTTP integration with Spark.

---

## 🎬 Part 5: Spark UI Deep Dive (10 minutes)

### Go back to Spark UI and show:

#### **Jobs Tab:**
- List of all executed jobs
- Job duration
- Stages count
- Click on a job to see details

#### **Stage Details:**
- DAG Visualization
- Task execution timeline
- Metrics (shuffle read/write, execution time)
- Success/failure status

#### **Tasks:**
- Individual task execution
- Executor assignment
- Duration metrics

#### **Storage:**
- Cached DataFrames (if any)
- Memory usage
- Persistence level

---

## 🎯 Key Points to Emphasize

### 1. **Spark Integration:**
✅ Backend creates Spark session  
✅ Spark UI starts automatically  
✅ Web interface connects to Spark UI  
✅ Real-time job monitoring  

### 2. **Data Processing:**
✅ Large-scale data processing with Spark  
✅ Distributed computing capabilities  
✅ Efficient aggregations and transformations  

### 3. **Machine Learning:**
✅ Two ML models trained in parallel  
✅ Linear regression for predictions  
✅ Model evaluation with RMSE  
✅ Future trend forecasting  

### 4. **Architecture:**
✅ Clean separation: Frontend → Backend → Spark  
✅ REST API for communication  
✅ Real-time monitoring integration  
✅ Scalable design  

---

## 🔍 Common Demo Questions & Answers

**Q: How does the frontend connect to Spark UI?**  
A: The backend (WebBackendServer) creates the Spark session which automatically starts the UI on port 4040. The backend exposes the Spark UI URL via `/api/spark-ui` endpoint, and the frontend opens it in a new window.

**Q: What ML algorithms are used?**  
A: Linear Regression from Spark MLlib for both temperature and sea level predictions. The pipeline includes StringIndexer for categorical features and VectorAssembler for feature combination.

**Q: Can this scale to larger datasets?**  
A: Yes! The code uses Spark DataFrames which can scale to massive datasets. Just change the master from `local[*]` to a cluster URL (e.g., `spark://master:7077`).

**Q: How is data processed?**  
A: Data flows through: Load CSV → Clean → Aggregate → Calculate Trends → ML Training → Predictions. All operations are distributed across Spark executors.

**Q: What technologies are used?**  
A: Apache Spark 3.5.0, Scala 2.12, Spark SQL, Spark MLlib, Akka HTTP 10.5.0, HTML/CSS/JavaScript.

---

## 📊 Expected Demo Outputs

### Console Output:
```
Spark Session initialized. UI: http://localhost:4040
Server online at http://localhost:8080/
Press RETURN to stop...
Temperature Prediction Model RMSE: [value]
Sea Level Prediction Model RMSE: [value]
```

### Web Interface Results:
- **Average Temperature:** ~16-18°C
- **Average CO₂ Level:** ~380-400 ppm
- **Average Sea Level:** ~15-20 mm
- **Annual Temp Increase:** ~0.03-0.05°C
- **Annual CO₂ Increase:** ~2-3 ppm
- **Annual Sea Level Rise:** ~1-2 mm

### Spark UI:
- Multiple jobs executed
- Stages with successful tasks
- Execution metrics visible
- No failed tasks

---

## ✅ Demo Checklist

Before the demo, ensure:
- [ ] Java JDK is installed
- [ ] SBT is installed
- [ ] Project compiles successfully
- [ ] Ports 8080 and 4040 are available
- [ ] Browser is ready (Chrome/Firefox recommended)
- [ ] Have multiple browser tabs ready

During the demo:
- [ ] Show project structure and files
- [ ] Explain the architecture
- [ ] Start the server and show console output
- [ ] Open Spark UI and explain tabs
- [ ] Open web interface
- [ ] Check Spark status
- [ ] Run analysis while monitoring Spark UI
- [ ] Show results and predictions
- [ ] Explain the code
- [ ] Answer questions

---

## 🎓 Learning Outcomes Demonstrated

This project demonstrates proficiency in:

1. **Spark Core Concepts:**
   - RDDs and DataFrames
   - Transformations and actions
   - Distributed computing

2. **Spark SQL:**
   - Schema definition
   - Data loading from CSV
   - Aggregations and window functions

3. **Spark MLlib:**
   - ML pipelines
   - Feature engineering
   - Model training and evaluation
   - Predictions

4. **Scala Programming:**
   - Object-oriented programming
   - Functional programming
   - Type safety
   - Pattern matching

5. **Web Development:**
   - Backend API design
   - REST principles
   - Frontend-backend integration
   - Real-time monitoring

6. **Big Data Architecture:**
   - Layered architecture
   - Service integration
   - Monitoring and observability

---

## 📞 Post-Demo

**Follow-up items to show:**
- README.md for detailed documentation
- ARCHITECTURE.md for system design
- QUICKSTART.md for easy setup
- Source code organization
- Configuration files
- Sample data

**Potential improvements to discuss:**
- Add more ML algorithms (Random Forest, Gradient Boosting)
- Implement data visualization with Chart.js
- Add authentication and authorization
- Deploy to cloud (AWS EMR, Databricks)
- Add batch processing capabilities
- Implement streaming data analysis

---

**Ready to impress! 🚀🌍**

**Project by:** Varsha Sangari N K  
**Registration Number:** 927623BAD120
