library(shiny)
library(class)

server <- function(input, output) {
  
  prediction <- eventReactive(input$predict, {
    
    # Collect user inputs
    user_input <- data.frame(
      Sepal.Length = input$sepal_length,
      Sepal.Width = input$sepal_width,
      Petal.Length = input$petal_length,
      Petal.Width = input$petal_width
    )
    
    # Apply K-nearest neighbors
    result <- knn(
      train = iris[, 1:4],
      test = user_input,
      cl = iris$Species,
      k = 5
    )
    
    as.character(result)
  })
  
  # Display prediction
  output$prediction <- renderText({
    
    req(prediction())
    
    paste("Predicted species:", prediction())
    
  })
  
}