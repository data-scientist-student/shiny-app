# Iris Flower Predictor

## Overview

The Iris Flower Predictor is a simple interactive Shiny application that predicts the species of an iris flower based on four measurements.

The application uses the K-nearest neighbors (KNN) classification algorithm and the built-in Iris dataset in R.

## Features

- Interactive sliders for flower measurements.
- Prediction using the KNN algorithm.
- Classification into three species:
  - Setosa
  - Versicolor
  - Virginica

## How to use the application

1. Adjust the four sliders to enter the flower measurements.
2. Click the "Predict flower species" button.
3. Read the predicted species displayed on the screen.

## Requirements

R and the following packages:

```r
install.packages("shiny")
install.packages("class")
```

## How to run locally

1. Download `ui.R` and `server.R`.
2. Save both files in the same folder.
3. Open that folder as an RStudio project.
4. Run the following command:

```r
shiny::runApp()
```

## Methodology

The application uses the K-nearest neighbors algorithm with k = 5.

It compares the user's flower measurements with observations from the Iris dataset and predicts the most common species among the five nearest observations.

## Author

Matteo Elia
