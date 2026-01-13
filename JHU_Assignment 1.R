unzip ("C:/Users/user/Desktop/Sample/rprog_data_specdata.zip", exdir = "specdata")

pollutantmean <- function(directory, pollutant, id=1:332){
  sfiles <- list.files ("specdata", full.names = TRUE)
  s <- data.frame ()
  for (i in id) {
    s <- rbind (s, read.csv(sfiles[i]))
  }

  if (pollutant == "sulfate") {
    print(mean (s$sulfate, na.rm = T))
  } else {
    print(mean (s$nitrate, na.rm = T))
  }
}

