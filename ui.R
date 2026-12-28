library(shiny)

ui <- fluidPage(
  
  titlePanel("Iris Flower Predictor"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      h4("Enter flower measurements"),
      
      sliderInput(
        "sepal_length",
        "Sepal length (cm):",
        min = 4.0, max = 8.0, value = 5.8, step = 0.1
      ),
      
      sliderInput(
        "sepal_width",
        "Sepal width (cm):",
        min = 2.0, max = 4.5, value = 3.0, step = 0.1
      ),
      
      sliderInput(
        "petal_length",
        "Petal length (cm):",
        min = 1.0, max = 7.0, value = 4.0, step = 0.1
      ),
      
      sliderInput(
        "petal_width",
        "Petal width (cm):",
        min = 0.1, max = 2.5, value = 1.2, step = 0.1
      ),
      
      actionButton(
        "predict",
        "Predict flower species",
        class = "btn-primary"
      ),
      
      hr(),
      
      h4("How to use this application"),
      
      p("1. Adjust the four sliders according to the flower measurements."),
      
      p("2. Click the Predict flower species button."),
      
      p("3. Read the predicted species in the results section."),
      
      p("The application uses the Iris dataset included in R and a K-nearest neighbors (KNN) algorithm."),
      
      p("No previous knowledge of statistics or machine learning is required.")
    ),
    
    mainPanel(
      
      h3("Prediction result"),
      
      wellPanel(
        h4(textOutput("prediction"))
      ),
      
      p("The prediction is based on the five most similar flowers in the Iris dataset."),
      
      h4("About the application"),
      
      p("The Iris Flower Predictor classifies flowers into three species:"),
      
      tags$ul(
        tags$li("Setosa"),
        tags$li("Versicolor"),
        tags$li("Virginica")
      ),
      
      p("The model compares the measurements entered by the user with observations from the original dataset.")
    )
  )
)