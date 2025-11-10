# 📊 Customer Churn Analysis — SQL & Data Insights

This repository provides an end‑to‑end SQL-driven exploration of **customer churn behavior** using the `churn` dataset. The goal is to analyze behavioral, demographic, and service-related factors that influence customer churn in a subscription-based telecom environment.

---

## 📁 Dataset Structure

**Table:** `churn`

Includes key attributes:

### **Customer Demographics**

* `customerID`
* `gender`
* `SeniorCitizen`
* `Partner`
* `Dependents`

### **Subscription & Services**

* `tenure`
* `PhoneService`
* `MultipleLines`
* `InternetService`
* `OnlineSecurity`
* `OnlineBackup`
* `DeviceProtection`
* `TechSupport`
* `StreamingTV`
* `StreamingMovies`
* `Contract`
* `PaperlessBilling`
* `PaymentMethod`

### **Financial Metrics**

* `MonthlyCharges`
* `TotalCharges`

### **Target Variable**

* `Churn`

This structure enables analysis from multiple angles: financial burden, service combinations, demographic churn patterns, and retention indicators.

---

## 🎯 Research Questions Investigated

The SQL scripts address the following analytical domains:

### **Churn Overview**

* Overall churn rate
* Churn distribution by gender, senior citizen status, partners, and dependents

### **Tenure & Lifecycle Behavior**

* Churn variation across tenure groups
* Average tenure for churned vs retained customers
* Highest-churn tenure categories

### **Financial Indicators**

* Average monthly charges of churned vs non-churned customers
* Lifetime spending (`TotalCharges`) and churn
* Revenue comparison by payment method and service type

### **Contract & Billing Factors**

* Churn rates by contract type (Month-to-month, One-year, Two-year)
* Impact of paperless billing
* Payment method distribution and churn influence

### **Service Usage Patterns**

* Internet service type (Fiber/DLS/None) and churn tendencies
* Churn patterns among users of:

  * OnlineSecurity
  * OnlineBackup
  * DeviceProtection
  * TechSupport
  * StreamingTV & StreamingMovies
* Effect of having **multiple value-added services** on churn rate

### **Interaction Effects & Risk Profiling**

* Correlation between key features and churn
* Profiles of top 5 high-churn customer segments
* Single-line vs multiple-line churn distribution
* Customers with both phone & internet services and their churn probability

---

## 🗂️ SQL Modules Included

### **A. Core Summary Metrics**

* Customer counts
* Gender distribution
* Churn counts
* Unique payment methods

### **B. Churn Analysis**

* Churn by demographics
* Churn by contract type
* Churn by service features
* Tenure group churn segmentation

### **C. Financial Analytics**

* Average charges
* Revenue by payment method
* High-value customer identification

### **D. Service Behavior Insights**

* Online services vs churn
* Multiple service category churn
* Streaming services distribution

### **E. Advanced Churn Profiling**

* Top churn-associated variables
* Customer risk segmentation
* High-total-charge non-churned customers

---

## 🧭 Purpose of This Project

This repository demonstrates:

* Practical SQL use for **customer churn analytics**
* How to extract actionable insights from raw subscription and billing data
* Feature-level churn segmentation for potential ML/retention modelling
* How telecom datasets can be explored from business, financial, and behavioral perspectives

Useful for:

* Data science and analytics learners
* Telecom domain analysts
* SQL practitioners building analytical portfolios
* Churn prediction model preparation

---

## ✅ Optional Enhancements

You may extend this project with:

* Python churn prediction models (Logistic Regression, XGBoost)
* Visual dashboards (Power BI / Tableau)
* Feature engineering pipelines
* Exploratory Data Analysis (EDA) notebooks

---
