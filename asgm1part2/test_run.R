setwd("/Users/nghec/DATA501/Assignment1/DATA501_AGM1P2/asgm1part2")
library(usethis)
library(devtools)
library(roxygen2)
library(testthat)

use_r("Compile_script.R")
use_r("zzz.R")
use_package("Rcpp",type="LinkingTo")
usethis::use_package("Rcpp", type = "Imports")
devtools::document()
Rcpp::compileAttributes()
devtools::load_all()
#devtools::build(clean = TRUE)
#devtools::install()
devtools::check()
student_number<-544
csv_path <- system.file("extdata", "Data501_Dataset_Assignment1.csv", package = "asgm1part2")
print(csv_path)  # should print an actual path
sample2 <- read.csv(csv_path) + student_number
sample3 <- as.numeric(sample2[[1]])

library(asgm1part2)
val_A<-my_function_A(sample3)
val_B<-my_function_B(sample3)
print(paste("Mean ",val_A))
print(paste("Variance ",val_B))

?my_function_A

#create license
use_mit_license()
#create vignette
usethis::use_vignette("my-vignette")
#####
#Test
#####
usethis::use_test("my_function_A")
usethis::use_test("my_function_B")
