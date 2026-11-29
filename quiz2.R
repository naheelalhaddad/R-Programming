library(readxl)
path = "C:\\Users\\ASU\\Documents\\R Programming\\quiz2.xlsx"

section1 = read_excel(path, sheet = "section1", col_names = TRUE)
section1

section2 = read_excel(path, sheet = "section2", col_names = TRUE)
section2

section3 = read_excel(path, sheet = "section3", col_names = TRUE)
section3

length(section2)
dim(section1)

section1$Total = section1$Exam1 + section1$Exam2 + section1$Exam3
section1

section2$Total = section2$Exam1 + section2$Exam2 + section2$Exam3
section2

section3$Total = section3$Exam1 + section3$Exam2 + section3$Exam3
section3

count = 0
for(i in 1:4){
  if(section1$Total[i] >=45){
    count = count+1
  }
  if(section2$Total[i] >=45){
    count = count+1
  }
  
  if(section3$Total[i] >=45){
    count = count+1
  }
}
count






