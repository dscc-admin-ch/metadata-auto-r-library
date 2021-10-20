stringify <- function(filters) {
  string=""
  for (prop in ls(filters)) {
    for (value in filters[[prop]]){
      if (string=="") {
        string = glue("{prop}={value}")
      } else {
        string = paste(string, glue("{prop}={value}"), sep="&")
      }
    }
  }
  string
}
