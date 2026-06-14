# ITSM Analytics System

An AI-powered IT Service Management (ITSM) Analytics Platform built using **MySQL, Python, Gradio, Plotly, and Hugging Face Spaces**.

This project provides comprehensive analytics, reporting, and dashboarding capabilities for IT Service Management processes including Incident Management, Problem Management, Change Management, SLA Monitoring, and IT Operations Analytics.

---

## 🚀 Features

### Incident Management

* Incident Logging
* Priority Tracking
* SLA Monitoring
* Status Tracking
* Incident Analytics
* Mean Time to Resolution (MTTR) Analysis

### Problem Management

* Root Cause Tracking
* Problem Trend Analysis
* Workaround Management
* Problem Lifecycle Monitoring

### Change Management

* Change Scheduling
* Risk Assessment & Tracking
* Rollback Planning
* Change Success Analysis

### Dashboard Analytics

* KPI Dashboard
* Priority Distribution Analysis
* Monthly Incident Trends
* Open vs Closed Incident Tracking
* SLA Breach Monitoring
* Assignment Group Performance Analytics

---

## 🛠️ Technologies Used

| Technology          | Purpose                    |
| ------------------- | -------------------------- |
| MySQL               | Database Management        |
| Python              | Backend Development        |
| SQLAlchemy          | Database Connectivity      |
| Pandas              | Data Processing & Analysis |
| Gradio              | Interactive Dashboard UI   |
| Plotly              | Interactive Visualizations |
| Hugging Face Spaces | Cloud Deployment           |

---

## 🏗️ Project Architecture

```text
MySQL Database
       │
       ▼
Python + SQLAlchemy
       │
       ▼
Pandas Data Processing
       │
       ▼
Gradio Dashboard
       │
       ▼
Hugging Face Deployment
```

---

## 📂 Project Structure

```text
itsm_project/
│
├── app.py
├── db_connection.py
├── analytics.py
├── requirements.txt
├── README.md
│
├── sql/
│   ├── schema.sql
│   └── inserts.sql
│
├── modules/
│   ├── incidents.py
│   ├── problems.py
│   └── changes.py
│
├── assets/
│
└── notebooks/
```

---

## 🗄️ Database Design

### Master Tables

* departments
* users
* category
* priority
* status
* assignment_group

### Transaction Tables

* incident
* problem
* change

### Mapping Tables

* incident_problem_map
* change_ci_map

---

## 📊 Analytics Capabilities

### Incident Analytics

* Incident Volume Tracking
* MTTR Analysis
* Priority Distribution
* Resolution Performance
* SLA Compliance Monitoring

### Problem Analytics

* Root Cause Analysis
* Problem Trend Monitoring
* Recurring Issue Identification

### Change Analytics

* Change Success Rate
* Risk Analysis
* Change Impact Monitoring
* Rollback Tracking

### Operational Dashboards

* Executive KPI Dashboard
* Service Desk Performance
* Assignment Group Analytics
* Monthly Service Trends

---

## 🤖 Future AI Enhancements

The platform is designed to support future AI and Generative AI capabilities, including:

* AI-Based Ticket Classification
* Sentiment Analysis of Ticket Descriptions
* Root Cause Prediction
* Intelligent Ticket Assignment
* Generative AI ITSM Assistant
* Change Risk Prediction
* Predictive SLA Breach Alerts
* Conversational Analytics Interface

---

## 🎯 Learning Objectives

This project demonstrates practical implementation of:

* Relational Database Design
* ITSM Data Modeling
* SQL Querying and Optimization
* Python Database Integration
* Interactive Dashboard Development
* Data Analytics and Visualization
* Cloud Deployment using Hugging Face Spaces
* AI and Generative AI Integration Concepts

---

## ▶️ Running the Application

### Clone the Repository

```bash
git clone <repository-url>
cd itsm_project
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Configure Database

Update database credentials in:

```python
db_connection.py
```

### Launch Application

```bash
python app.py
```

The Gradio dashboard will be available in your browser.

---

## 👨‍💻 Author

**Hasan Raza Ali**

Senior Lead Data Science | AI & Analytics

* Data Science
* Artificial Intelligence
* Business Analytics
* Generative AI
* ITSM Analytics

---

## 📜 License

This project is intended for educational, learning, demonstration, and research purposes.
