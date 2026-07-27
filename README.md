# 🌱 Agricultural Weed Classification (El Oued Region)

An End-to-End Deep Learning project developed as a Bachelor's (Licence) graduation thesis in 2024. This system is designed to optimize precision agriculture by automatically detecting and classifying four prevalent types of agricultural weeds in the fields of the El Oued region.

## 🚀 Project Overview & Methodology

This project followed a rigorous scientific methodology consisting of five main stages:

### 1. Data Collection
A custom dataset of **1,004 images** was gathered, balanced evenly across four major weed species (approximately 250 images per class):
*   **Chenopodium** (المزريطة)
*   **Cynodon** (النجم)
*   **Malva** (الخبيز)
*   **Polypogon** (ذيل الفار)

### 2. Data Processing
To ensure robust model training, the raw images underwent several preprocessing steps:
*   **Data Augmentation:** Applied transformations (rotation, shifting, shearing, zooming) to artificially expand the dataset and prevent overfitting.
*   **Resizing:** Standardized all images to `224x224` pixels to meet deep learning architecture requirements.
*   **Splitting:** Divided the dataset into 80% for training (805 images) and 20% for validation (199 images).

### 3. Building and Training Models
Two parallel approaches were tested to achieve the highest accuracy:
*   **Custom CNN:** Designed a sequential Convolutional Neural Network from scratch (using Conv2D, MaxPooling2D, Dropout, Flatten, and Dense layers).
*   **Transfer Learning:** Adapted powerful pre-trained models including **VGG-16**, **MobileNetV2**, and **Inception-v3**.

### 4. Evaluation
*   **Performance:** The **Inception-v3** model significantly outperformed the others, achieving a validation accuracy of **93.46%**.
*   **Real-world Testing:** A Confusion Matrix was utilized on an independent test dataset (real images taken from potato fields in Guemar) to analyze the model's strengths and weaknesses in distinguishing specific weed classes.

---

## 📁 Repository Structure & Deployment

The winning model (Inception-v3) was exported in `.h5` format for web integration and converted to `.tflite` for efficient mobile deployment. The repository is structured as follows:

### 🧠 `ai-core/`
Contains the Jupyter Notebooks detailing the data preprocessing, model training, evaluation metrics, and the confusion matrix analysis.
> ![AI Core Training Analysis](https://i.imgur.com/9SGQE3a.png)

### 🌐 `web-app/`
A responsive Web Application built with **Flask** (Python, HTML, CSS, JavaScript) and **integrated with the trained `.h5` model**. It allows farmers to upload images of weeds for instant diagnosis and provides an informational library about these specific species.
> ![Web App Interface](https://i.imgur.com/LjlS4jU.jpeg)

### 📱 `mobile-app/`
A cross-platform smartphone application developed using **Flutter** and **Java**. It integrates the `.tflite` model, enabling users to capture a photo directly from their camera or upload from the gallery for real-time edge AI classification.
> ![Mobile App Interface](https://i.imgur.com/DKYWpNK.png)

---

## 📥 Download Pre-trained Models

Due to GitHub's file size limits, the trained deep learning models (>100MB) are hosted in the **Releases** section. Before running the web or mobile applications, please follow these steps:

1.  **Web App Model:** Download `Projet_InceptionV3_model.h5` and place it directly inside the `web-app/` directory.
2.  **Mobile App Model:** Download `model_unquant2.tflite` and place it inside the `mobile-app/assets/` directory.

👉 [Click here to download the models from the Releases page](https://github.com/Radebr/Agricultural-Weed-Classification/releases/tag/v1.0.0)

## 👨‍💻 Author

**Ramdane Bouroga**
*Bachelor's Graduation Project (2024)*
