
library(shiny)

shinyServer(function(input, output) {
  
  # Calculate the average measurements for each species
  iris_data <- iris[, 1:4]
  
  centroids <- sapply(levels(iris$Species), function(sp) {
    colMeans(iris[iris$Species == sp, 1:4])
  })
  
  # Standard deviations for scaling the measurements
  scales <- apply(iris_data, 2, sd)
  
  # Calculate prediction
  prediction <- reactive({
    
    flower <- c(
      input$sepal_length,
      input$sepal_width,
      input$petal_length,
      input$petal_width
    )
    
    differences <- sweep(centroids, 1, flower, "-")
    
    distances <- colSums(
      (differences / scales)^2
    )
    
    names(which.min(distances))
  })
  
  # Display predicted species
  output$prediction <- renderText({
    
    paste("Predicted species:", prediction())
  })
  
  # Display comparison table
  output$comparison <- renderTable({
    
    species <- prediction()
    
    data.frame(
      Measurement = names(iris_data),
      Your_Value = c(
        input$sepal_length,
        input$sepal_width,
        input$petal_length,
        input$petal_width
      ),
      Species_Average = centroids[, species]
    )
  })
  
})
