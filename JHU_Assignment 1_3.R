## The content of ## was recommended by chatgpt

unzip ("C:/Users/user/Desktop/Sample/rprog_data_specdata.zip", exdir = "specdata")

corr <- function (directory, threshold = 0){
  sfiles <- list.files (directory, full.names = TRUE)
  
  sx <- data.frame ()
  
  ## out<- numeric(0)
  
  for (i in 1:332){
    s <- read.csv(sfiles[i])
    L <- length (which (!is.na(s$sulfate) & !is.na(s$nitrate)))
    
    ## L <- sum(complete.cases(s[, c("sulfate", "nitrate")]))
    
    
    s<- s[which (!is.na(s$sulfate) & !is.na(s$nitrate)),]
    if (L > threshold) {
      C <- cor (s$sulfate, s$nitrate)
      N <- data.frame (i, C)
      sx <- rbind (sx, N)
    }
    
    ## if (L > threshold) {
    ## out <- c(out, cor(s$sulfate, s$nitrate, use = "complete.obs"))
    ## }
    
  }
  sx$C
  
  ## out
  
}




