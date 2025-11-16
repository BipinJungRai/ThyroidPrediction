# Thyroid Disease Classification

## [COM3018 - Practical Business Analytics](https://catalogue.surrey.ac.uk/2024-5/module/COM3018) | 2024/5

[![Grade](https://img.shields.io/badge/Grade-65%25-yellow)](https://github.com/BipinJungRai/ThyroidPrediction)
[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Scikit-learn](https://img.shields.io/badge/Scikit--learn-1.0+-orange.svg)](https://scikit-learn.org/)
[![University](https://img.shields.io/badge/University-Surrey-green.svg)](https://www.surrey.ac.uk/)

## 📋 Project Overview

This repository contains a **multi-class classification** project developed for the **[COM3018 - Practical Business Analytics](https://catalogue.surrey.ac.uk/2024-5/module/COM3018)** module coursework at the University of Surrey (2024/5). The project focuses on predicting thyroid disease conditions using machine learning techniques, achieving a coursework grade of **65%**.

### Objective

Develop and evaluate machine learning models to classify patients into three thyroid condition categories:
- **Negative** (Class 0): No thyroid disease
- **Hyperthyroid** (Class 1): Overactive thyroid
- **Hypothyroid** (Class 2): Underactive thyroid

---

## 🎯 Problem Statement

Thyroid disorders are common endocrine system diseases that affect millions worldwide. Early and accurate diagnosis is crucial for effective treatment. This project aims to:

1. Build predictive models using patient demographic data and thyroid function test results
2. Compare performance of multiple machine learning algorithms
3. Identify the most effective model for thyroid disease classification
4. Optimize model performance through hyperparameter tuning

---

## 📊 Dataset

### Dataset Structure
- **Training Set**: 771 samples
- **Validation Set**: 257 samples  
- **Test Set**: 258 samples
- **Total Features**: 24 (including engineered features)

### Features

#### Demographic & Clinical Features
- `age`: Patient age
- `sex`: Gender (binary)
- `on_thyroxine`: Currently on thyroxine medication
- `query_on_thyroxine`: Query regarding thyroxine
- `on_antithyroid_meds`: On antithyroid medication
- `sick`: Currently sick
- `pregnant`: Pregnancy status
- `thyroid_surgery`: History of thyroid surgery
- `I131_treatment`: Radioactive iodine treatment history
- `query_hypothyroid`: Query regarding hypothyroidism
- `query_hyperthyroid`: Query regarding hyperthyroidism
- `lithium`: Lithium treatment
- `goitre`: Presence of goitre
- `tumor`: Presence of tumor
- `hypopituitary`: Hypopituitary condition
- `psych`: Psychiatric condition

#### Laboratory Test Results (Thyroid Function Tests)
- `TSH`: Thyroid Stimulating Hormone (normalized)
- `T3`: Triiodothyronine (normalized)
- `TT4`: Total Thyroxine (normalized)
- `T4U`: Thyroxine Uptake (normalized)
- `FTI`: Free Thyroxine Index (normalized)

#### Engineered Features
- `TSH_T3`: Interaction between TSH and T3
- `FTI_Ratio`: Custom ratio feature

### Target Variable
- `target`: Multi-class label (0, 1, 2)

---

## 🧪 Machine Learning Models

### Models Implemented

#### 1. Support Vector Machine (SVM)
- **Type**: Individual model implementation
- **Kernel**: Linear and RBF kernels tested
- **Hyperparameters Tuned**:
  - `C`: [0.1, 1, 10, 100]
  - `gamma`: [0.01, 0.1, 1, 10]
  - `kernel`: ['linear', 'rbf']
- **Best Parameters**: C=0.1, gamma=0.01, kernel='linear'

#### 2. Random Forest Classifier
- **Type**: Shared model (ensemble method)
- **Hyperparameters Tuned**:
  - `n_estimators`: [100, 200, 300, 400]
  - `max_depth`: [10, 20, 30, None]
  - `min_samples_split`: [2, 10, 20]
  - `min_samples_leaf`: [1, 2, 5]
  - `max_features`: ['sqrt', 'log2']
  - `class_weight`: ['balanced', None]
  - `criterion`: ['gini', 'entropy']
- **Best Parameters**: 
  - n_estimators=400
  - max_depth=10
  - criterion='gini'
  - class_weight='balanced'
  - min_samples_split=20
  - max_features='sqrt'

#### 3. Neural Network (MLP Classifier)
- Multi-layer Perceptron for complex pattern recognition
- Additional model explored in some experiments

---

## 📈 Evaluation Metrics

Models were evaluated using comprehensive metrics suitable for multi-class classification:

- **Weighted Precision**: Overall precision across all classes
- **Weighted Recall**: Overall recall across all classes
- **ROC-AUC Score**: Area Under the ROC Curve (multi-class OVR)
- **Balanced Accuracy**: Accounts for class imbalance
- **Matthews Correlation Coefficient (MCC)**: Measures prediction quality
- **Class-specific Metrics**: Precision, Recall, and Accuracy per class
- **Confusion Matrix**: Visual representation of classification results

---

## 📁 Repository Structure

```
ThyroidPrediction/
│
├── Datasets/
│   ├── train_data.csv          # Training dataset (771 samples)
│   ├── val_data.csv            # Validation dataset (257 samples)
│   └── test_data.csv           # Test dataset (258 samples)
│
├── Jupyter Notebooks/
│   ├── COM3018_6681486.ipynb   # SVM + Random Forest
│   ├── COM3018_6699931.ipynb   # KNN + Random Forest
│   ├── COM3018_6732198.ipynb   # Gradient Boosting + Random Forest
│   ├── COM3018_6779255.ipynb   # Logistic Regression + Random Forest
│   └── COM3018_6779326.ipynb   # MLP (Neural Network) + Random Forest
│
├── Discriptor/
│   └── Assessment Brief COM3018-COMM053 2024 - 25.pdf
│
├── Plots and Summary/          # Model performance visualizations (missing)
│
├── R Scripts/                  # R-based analysis scripts
│
└── README.md                   # This file
```

---

## 🚀 Getting Started

### Prerequisites

```bash
Python 3.8+
pip (Python package installer)
```

### Installation

1. **Clone the repository**:
```bash
git clone https://github.com/BipinJungRai/ThyroidPrediction.git
cd ThyroidPrediction
```

2. **Install required packages**:
```bash
pip install matplotlib scikit-learn pandas numpy
```

### Running the Notebooks

1. Navigate to the `Jupyter Notebooks/` directory
2. Open any notebook in Jupyter Lab or Jupyter Notebook:
```bash
jupyter notebook
```
3. Run cells sequentially to reproduce results

---

## 🔬 Methodology

### 1. Data Preprocessing
- Loaded pre-split train/validation/test datasets
- Verified data integrity and checked for missing values
- All features were pre-normalized/standardized
- Engineered features (TSH_T3, FTI_Ratio) already included

### 2. Model Development
- Implemented multiple classification algorithms
- Used GridSearchCV for hyperparameter optimization
- 5-fold cross-validation for robust parameter selection
- Separate validation set for model selection

### 3. Model Evaluation
- Comprehensive metrics for multi-class classification
- Class-specific performance analysis
- Confusion matrices for error analysis
- Comparison across train/validation/test sets

### 4. Hyperparameter Tuning
- Systematic grid search approach
- Balanced consideration of precision and recall
- Class weight balancing for imbalanced datasets
- Regularization to prevent overfitting

---

## 📊 Key Results

### Performance Highlights

The models achieved strong performance in thyroid disease classification:

- **High Hypothyroid Detection**: Models consistently achieved >90% recall for hypothyroid cases
- **Balanced Performance**: Random Forest with balanced class weights showed best overall performance
- **Challenge Area**: Hyperthyroid class (minority class) presented the greatest classification challenge
- **ROC-AUC Scores**: Models achieved >0.95 ROC-AUC scores, indicating excellent discrimination ability

### Model Comparison

| Metric | SVM | Random Forest |
|--------|-----|---------------|
| Complexity | Lower | Higher |
| Training Time | Faster | Slower |
| Interpretability | Moderate | Higher (feature importance) |
| Hyperparameter Sensitivity | High | Moderate |

---

## 🎓 Learning Outcomes

This coursework demonstrated proficiency in:

1. **Machine Learning Pipeline Development**: End-to-end model development from data loading to evaluation
2. **Multi-class Classification**: Handling imbalanced multi-class problems
3. **Hyperparameter Optimization**: Systematic grid search and cross-validation
4. **Model Evaluation**: Comprehensive metrics selection and interpretation
5. **Ensemble Methods**: Understanding and implementing Random Forest
6. **Support Vector Machines**: SVM implementation with kernel selection
7. **Medical Data Analysis**: Working with healthcare datasets and clinical features

---

## 🛠️ Technologies Used

- **Python 3.8+**: Primary programming language
- **Pandas**: Data manipulation and analysis
- **NumPy**: Numerical computing
- **Scikit-learn**: Machine learning algorithms and evaluation
- **Matplotlib**: Data visualization
- **Jupyter Notebook**: Interactive development environment

---

## 📚 Key Concepts Applied

- Multi-class Classification
- Supervised Learning
- Cross-validation
- Grid Search Optimization
- Ensemble Learning (Random Forest)
- Support Vector Machines
- Class Imbalance Handling
- Feature Engineering
- Model Evaluation Metrics
- Confusion Matrix Analysis

---

## 🔍 Future Improvements

Potential enhancements for higher performance:

1. **Advanced Feature Engineering**: Create domain-specific interaction features
2. **SMOTE**: Synthetic Minority Over-sampling Technique for class imbalance
3. **Ensemble Stacking**: Combine multiple models for better predictions
4. **Deep Learning**: Explore neural network architectures
5. **Feature Selection**: Use recursive feature elimination
6. **Calibration**: Probability calibration for better confidence estimates
7. **Explainability**: Implement SHAP values for model interpretation

---

## 👥 Contributors

- **Student IDs**: 6681486, 6699931, 6732198, 6779255, 6779326
- **Course**: COM3018 - Practical Business Analytics
- **Institution**: University of Surrey
- **Academic Year**: 2024-25

---

## 📄 License

This project was submitted as coursework for COM3018 at the University of Surrey. All rights reserved.

---

## 🙏 Acknowledgments

- University of Surrey for providing the coursework framework
- Course instructors for guidance on machine learning best practices
- Scikit-learn community for comprehensive documentation
- Original thyroid disease dataset providers

---

## 📞 Contact

For questions about this coursework project, please refer to the course module on Canvas or contact through the University of Surrey student portal.

---

**Note**: This project was developed as part of academic coursework. The models and analysis presented here are for educational purposes.
