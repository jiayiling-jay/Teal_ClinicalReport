# install.packages("teal")
library(teal) 

app <- teal::init(
  data = teal_data(
    "IRIS" = iris,
    "MTCARS" = mtcars
  ),
  modules = example_module(label = "Customized Label Here"#,
                           #datanames = "IRIS" # will preset only iris, but not mtcars
                           ),
  header = "My first teal app",
  footer = "This is a test."
)
shinyApp(app$ui, app$server)
