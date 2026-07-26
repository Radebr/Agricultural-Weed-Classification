# 🌱 Agricultural Weed Classification

An End-to-End Deep Learning system designed to optimize agricultural practices by detecting and classifying various types of weeds. Developed with a focus on precision agriculture for fields in the El Oued region, this system integrates AI-guided targeted classification across both Web and Mobile platforms.

## 🚀 Project Overview

The Smart Pivot project provides an intelligent solution to identify weed species (such as Chenopodium, Cynodon, Malva, and Polypogon). By leveraging Convolutional Neural Networks (CNNs), specifically the InceptionV3 architecture, the system offers high-accuracy predictions to assist in automated and targeted agricultural spraying.

## 📁 Repository Structure

The project is divided into three main components:

*   **`ai-core/`**: Jupyter Notebooks containing the data preprocessing, model training, and evaluation pipelines used to build the deep learning models.
*   **`web-app/`**: A robust Flask-based Web Application providing a user-friendly interface for uploading images and receiving real-time classification results.
*   **`mobile-app/`**: A cross-platform Mobile Application built with Flutter, allowing farmers and field workers to classify weeds directly using edge AI.

## 🛠️ Technologies & Frameworks

*   **Artificial Intelligence:** TensorFlow, Keras, OpenCV, NumPy
*   **Web Development:** Python, Flask, HTML/CSS, Jinja2
*   **Mobile Development:** Flutter, Dart, TensorFlow Lite (TFLite)

## 📥 Download Pre-trained Models

Due to GitHub's file size limits, the trained deep learning models (>100MB) are hosted in the **Releases** section. Before running the web or mobile applications, please follow these steps:

1.  **Web App Model:** Download `Projet_InceptionV3_model.h5` and place it directly inside the `web-app/` directory.
2.  **Mobile App Model:** Download `model_unquant2.tflite` and place it inside the `mobile-app/assets/` directory.
3.  **General Models:** You can place any of the downloaded `.tflite` or `.h5` files into the `models/` folder (if created) for testing and future development.

👉 [Click here to download the models from the Releases page](https://github.com/Radebr/Agricultural-Weed-Classification/releases/tag/v1.0.0)

## ⚙️ Setup and Installation (Web App)

To run the Flask web application locally:

1.  Clone this repository:
    `git clone https://github.com/Radebr/Agricultural-Weed-Classification.git`
2.  Navigate to the web app directory:
    `cd web-app`
3.  Install the required dependencies:
    `pip install -r requirements.txt`
4.  Run the application:
    `python projet.py`

## 👨‍💻 Author

**Ramdane Bouroga**
Master's Student in Artificial Intelligence and Data Science.
