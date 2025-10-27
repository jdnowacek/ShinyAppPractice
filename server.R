# server.R

function(input, output) {
  
  # Define our only output - a histogram
  output$histPlot <- renderPlot({
    
    # Generate 200 samples from normal distribution
    x <- rnorm(n = 200, 
               mean = input$mean,
               sd = sqrt(input$var))
    
    # Plot histogram
    hist(x, breaks = input$bin)
  })
}