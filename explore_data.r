# 1. set working directory / import setwd("C:/BI")                      
BTL 3 # or Session → Set Working Directory 
sales <- read.csv("sales.csv")       

# 2. look at the structure 
head(sales)          

# first 6 rows 
str(sales)           

# Excel: 
library(readxl); 
read_excel("sales.xlsx") 

# column names and types 
dim(sales)           
names(sales)        
summary(sales)      

# rows, columns # column names # min, quartiles, mean, max 

# 3. check data quality 
colSums(is.na(sales))    
sum(duplicated(sales))  

# missing values per column # duplicate rows # 

4. explore 
mean(sales$Amount); 
table(sales$Region) 
aggregate(Amount ~ Region, data = sales, FUN = sum) 

hist(sales$Amount)                       
# distribution boxplot(Amount ~ Region, data = sales)   
# compare, find outliers plot(sales$Ads, sales$Amount)            
# relationship cor(sales$Ads, sales$Amount)             
# correlation
