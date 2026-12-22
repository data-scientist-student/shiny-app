
library(shiny)

shinyUI(fluidPage(
  
  titlePanel("Iris Flower Species Predictor"),
  
  sidebarLayout(
    
    sidebarPanel(
      h4("Enter flower measurements"),
      
      sliderInput("sepal_length", "Sepal Length (cm)",
                  min = 4.3, max = 7.9, value = 5.1),
      
      sliderInput("sepal_width", "Sepal Width (cm)",
                  min = 2.0, max = 4.4, value = 3.5),
      
      sliderInput("petal_length", "Petal Length (cm)",
                  min = 1.0, max = 6.9, value = 1.4),
      
      sliderInput("petal_width", "Petal Width (cm)",
                  min = 0.1, max = 2.5, value = 0.2),
      
      helpText("Adjust the sliders to enter flower measurements.")
    ),
    
    mainPanel(
      h3("Prediction"),
      textOutput("prediction"),
      
      h4("How to use this application"),
      p("1. Adjust the four sliders."),
      p("2. Read the predicted iris species."),
      p("3. Compare your measurements with the average
        measurements for the predicted species."),
      
      h4("About the application"),
      p("This application uses the built-in R iris dataset.
        It compares your measurements with the average
        measurements of three iris species using a
        nearest-centroid classification algorithm."),
      
      h4("Measurement comparison"),
      tableOutput("comparison")
    )
  )
))
