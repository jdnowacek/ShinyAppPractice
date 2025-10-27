# ui.R

library(shiny)

fluidPage(
  
  # App name
  titlePanel("Simple histogram"),
  
  # Sidebar with a numeric input for mean and var
  # and a slider input for bin
  sidebarLayout(
    
    # Side panel
    sidebarPanel(
      # Mean
      numericInput(inputId = "mean",
                   label = "Mean of normal distributon.",
                   value = 0),
      # Var
      numericInput(inputId = "var",
                   label = "Variance of normal distributon.",
                   value = 1,
                   min = 0.01),
      # Bin
      sliderInput(inputId = "bin",
                  label = "Number of bins.",
                  value = 20,
                  min = 1,
                  max = 50)
    ),
    
    # Main panel
    # Placeholder for histogram plot
    mainPanel(
      plotOutput(outputId = "histPlot")
    )
  )
)