# 🌍 Climate Change Trend Analyzer

**Project by:** Varsha Sangari N K  
**Registration Number:** 927623BAD120

## 📋 Project Overview

The Climate Change Trend Analyzer is a comprehensive big data analytics application built with **Apache Spark** and **Scala** to process decades of historical climate data and identify global warming trends using machine learning. This project demonstrates the power of distributed computing for environmental science and policy-making.

### Problem Statement
Process decades of climate data to identify global warming trends using Spark ML.

### Use Case
Environmental science and policy making - analyzing historical climate patterns to predict future trends and inform decision-makers.

### Input Format
Historical climate datasets in CSV format containing:
- Year and Month
- Temperature measurements
- CO₂ levels
- Sea level data
- Precipitation
- Geographic regions

### Expected Output
- Visualized trends and predictions
- Statistical analysis of global climate changes
- Machine learning-based future predictions
- Interactive web interface with real-time Spark UI integration

---

## 🚀 Key Features

### 1. **Apache Spark Integration**
- Distributed data processing using Spark SQL
- Real-time Spark UI monitoring at `http://localhost:4040`
- Efficient processing of large climate datasets

### 2. **Machine Learning Pipeline**
- Temperature prediction using Linear Regression
- Sea level rise forecasting
- CO₂ trend analysis
- Model evaluation with RMSE metrics

### 3. **Web Backend API**
- RESTful API built with Akka HTTP
- Real-time connection to Spark jobs
- JSON-based data exchange
- Endpoints for analysis and monitoring

### 4. **Interactive Frontend**
- Modern web interface
- Direct integration with Spark UI
- Real-time job monitoring
- Visual display of climate statistics and predictions

---

## 📁 Project Structure

```
varsha project/
├── build.sbt                          # SBT build configuration
├── project/
│   ├── build.properties               # SBT version
│   └── plugins.sbt                    # SBT plugins
├── src/
│   └── main/
│       ├── scala/
│       │   └── com/
│       │       └── climate/
│       │           └── analyzer/
│       │               ├── ClimateDataProcessor.scala    # Data processing logic
│       │               ├── ClimateMLPipeline.scala       # ML pipeline
│       │               └── WebBackendServer.scala        # Web API server
│       └── resources/
│           ├── application.conf       # Application configuration
│           ├── logback.xml           # Logging configuration
│           └── web/
│               ├── index.html        # Frontend interface
│               ├── styles.css        # Styling
│               └── app.js            # Frontend logic
├── data/
│   └── climate_data.csv              # Sample climate dataset
└── README.md                         # This file
```

---

## 🛠️ Prerequisites

Before running the project, ensure you have the following installed:

### Required Software
1. **Java Development Kit (JDK) 8 or 11**
   - Download from: https://adoptium.net/
   - Verify: `java -version`

2. **Scala 2.12.x**
   - Download from: https://www.scala-lang.org/download/
   - Verify: `scala -version`

3. **SBT (Scala Build Tool) 1.9.x**
   - Download from: https://www.scala-sbt.org/download.html
   - Verify: `sbt -version`

4. **Apache Spark 3.5.0** (Optional - included as dependency)
   - SBT will download Spark libraries automatically

---

## 📦 Installation & Setup

### Step 1: Clone/Download the Project
```bash
cd "c:\Users\varsh\OneDrive\Desktop\varsha project"
```

### Step 2: Verify Project Structure
Ensure all files are present as shown in the Project Structure section above.

### Step 3: Compile the Project
```bash
sbt compile
```

This will:
- Download all dependencies (Spark, Akka HTTP, etc.)
- Compile Scala source files
- Set up the project environment

---

## ▶️ Running the Application

### Option 1: Run from SBT (Recommended)

1. **Start the Web Backend Server:**
```bash
sbt "runMain com.climate.analyzer.WebBackendServer"
```

This will:
- Initialize the Spark session
- Start the web server on `http://localhost:8080`
- Launch Spark UI on `http://localhost:4040`
- Display server status in the console

2. **Access the Application:**
   - Open your browser and navigate to: `http://localhost:8080`
   - You'll see the Climate Change Trend Analyzer interface

3. **Monitor Spark Jobs:**
   - Click "Open Spark UI" button to view real-time Spark job execution
   - Or directly visit: `http://localhost:4040`

### Option 2: Create Executable JAR

1. **Build the JAR file:**
```bash
sbt assembly
```

2. **Run the JAR:**
```bash
java -jar target/scala-2.12/ClimateChangeTrendAnalyzer-assembly-1.0.jar
```

---

## 🌐 Using the Web Interface

### 1. **Check Spark Status**
- Click "Check Spark Status" to verify Spark is running
- View the Application ID and Spark UI URL

### 2. **Open Spark UI**
- Click "Open Spark UI" to open the Spark monitoring interface in a new tab
- Monitor job execution, stages, and tasks in real-time

### 3. **Run Climate Analysis**
- Click "Run Climate Analysis" to start processing
- The Spark UI will automatically open to show progress
- Watch the analysis stages in real-time

### 4. **View Results**
After analysis completes, you'll see:
- **Global Climate Statistics:**
  - Average Temperature
  - Average CO₂ Levels
  - Average Sea Level

- **ML Predictions:**
  - Annual temperature increase trends
  - CO₂ level projections
  - Sea level rise forecasts
  - Confidence levels and recommendations

### 5. **View Active Jobs**
- Click "View Active Jobs" to see all running Spark jobs
- Each job shows its ID, status, and direct link to Spark UI

---

## 🔌 API Endpoints

The backend provides the following REST API endpoints:

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/health` | GET | Health check - returns service status |
| `/api/spark-ui` | GET | Get Spark UI URL |
| `/api/status` | GET | Get Spark session status and Application ID |
| `/api/analyze` | POST | Run climate data analysis |
| `/api/jobs` | GET | Get list of active Spark jobs |

### Example API Calls:

**Check Spark Status:**
```bash
curl http://localhost:8080/api/status
```

**Run Analysis:**
```bash
curl -X POST http://localhost:8080/api/analyze
```

---

## 📊 Understanding the Data Processing

### Data Pipeline:

1. **Data Loading** (`ClimateDataProcessor.loadClimateData`)
   - Reads CSV file with defined schema
   - Validates data types

2. **Data Cleaning** (`ClimateDataProcessor.cleanData`)
   - Removes null values
   - Filters invalid CO₂ readings
   - Removes duplicates

3. **Aggregation** (`ClimateDataProcessor.aggregateYearlyData`)
   - Groups by year and region
   - Calculates averages for all metrics

4. **Trend Analysis** (`ClimateDataProcessor.calculateTrends`)
   - Computes year-over-year changes
   - Identifies warming patterns

5. **ML Training** (`ClimateMLPipeline`)
   - Trains temperature prediction model
   - Trains sea level prediction model
   - Evaluates with RMSE metrics

6. **Predictions**
   - Generates future climate projections
   - Provides actionable recommendations

---

## 🔍 Spark UI Features

When you open the Spark UI (`http://localhost:4040`), you can monitor:

### **Jobs Tab**
- View all executed Spark jobs
- See job duration and status

### **Stages Tab**
- Detailed breakdown of each job stage
- Task execution timeline
- Shuffle read/write metrics

### **Storage Tab**
- Cached RDD/DataFrame information
- Memory usage statistics

### **Environment Tab**
- Spark configuration
- System properties
- Classpath entries

### **Executors Tab**
- Executor resource usage
- Task execution statistics
- Memory and disk usage

---

## 🧪 Testing the Application

### Manual Testing Steps:

1. **Verify Spark Session:**
   - After starting the server, check console output
   - Should see: "Spark Session initialized. UI: http://localhost:4040"

2. **Test API Endpoints:**
   ```bash
   # Test health
   curl http://localhost:8080/api/health
   
   # Test Spark UI URL
   curl http://localhost:8080/api/spark-ui
   
   # Test status
   curl http://localhost:8080/api/status
   ```

3. **Run Full Analysis:**
   - Use the web interface to run analysis
   - Verify Spark UI shows job execution
   - Check results display correctly

---

## 📝 Configuration

### Spark Configuration (`application.conf`)
- **Master:** local[*] (uses all available cores)
- **UI Port:** 4040
- **Driver Host:** localhost

### ML Configuration
- **Training Split:** 80%
- **Test Split:** 20%
- **Max Iterations:** 100
- **Regularization:** 0.3

### Web Server
- **Host:** localhost
- **Port:** 8080

---

## 🐛 Troubleshooting

### Issue: Spark UI not accessible
**Solution:** Ensure port 4040 is not in use. Change port in `application.conf` if needed.

### Issue: "Address already in use" on port 8080
**Solution:** Kill the process using port 8080 or change the port in configuration.

### Issue: SBT compilation errors
**Solution:** 
```bash
sbt clean
sbt compile
```

### Issue: Data file not found
**Solution:** Ensure `data/climate_data.csv` exists in the project root.

### Issue: Out of memory errors
**Solution:** Increase JVM heap size:
```bash
sbt -J-Xmx4G "runMain com.climate.analyzer.WebBackendServer"
```

---

## 🎯 Learning Outcomes

This project demonstrates:
1. **Spark SQL** - Distributed data processing and transformations
2. **Spark MLlib** - Machine learning pipeline creation and model training
3. **Scala Programming** - Functional programming with Spark APIs
4. **Web Development** - Backend API with Akka HTTP
5. **Real-time Monitoring** - Integration with Spark UI
6. **Data Analytics** - Climate trend analysis and predictions

---

## 🔮 Future Enhancements

- Add interactive charts using Chart.js or D3.js
- Implement more advanced ML models (Random Forest, Gradient Boosting)
- Add data visualization export (PDF reports)
- Implement batch processing for larger datasets
- Add authentication and user management
- Deploy to cloud (AWS EMR, Databricks)

---

## 📚 Technologies Used

- **Apache Spark 3.5.0** - Distributed computing framework
- **Scala 2.12.18** - Programming language
- **Spark SQL** - Structured data processing
- **Spark MLlib** - Machine learning library
- **Akka HTTP 10.5.0** - Web framework
- **SBT 1.9.7** - Build tool
- **HTML/CSS/JavaScript** - Frontend interface

---

## 👩‍💻 Author

**Varsha Sangari N K**  
Registration Number: 927623BAD120

---

## 📄 License

This project is created for educational purposes as part of Spark and Scala fundamentals coursework.

---

## 🙏 Acknowledgments

- Apache Spark community for excellent documentation
- Environmental data science resources
- Open source climate datasets

---

## 📞 Support

For issues or questions about this project:
1. Check the Troubleshooting section
2. Review Spark UI logs for job failures
3. Check console output for error messages

---

**Happy Analyzing! 🌍🔥📊**
