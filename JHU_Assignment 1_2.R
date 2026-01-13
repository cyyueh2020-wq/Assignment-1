unzip ("C:/Users/user/Desktop/Sample/rprog_data_specdata.zip", exdir = "specdata")
complete <- function (directory, id = 1:332) {
  sfiles <- list.files ("specdata", full.names = TRUE)
  
  Part2 <- data.frame()
  
  for (i in id) {
    
    s <- read.csv (sfiles[i])
    
    LL <- length (which (!is.na(s$sulfate) & !is.na(s$nitrate)))
    
    Part2_1 <- data.frame (i, LL)
    
    Part2 <- rbind (Part2, Part2_1)
  }

  colnames (Part2) <- c("id", "nobs")
  Part2
  
}

