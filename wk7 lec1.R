library(readxl)
path = r"(C:\Users\ASU\Documents\R Programming\scores.xlsx)"
ali = read_excel(path, sheet = "Stud1")
ali
amal = read_excel(path, sheet = "Stud2")
amal
rawan = read_excel(path, sheet = "Stud3")
rawan


ali$score = ali$v1 + ali$v2 + ali$v3 + ali$v4
ali

amal$score = amal$v1 + amal$v2 + amal$v3 + amal$v4
amal

rawan$score = rawan$v1 + rawan$v2 + rawan$v3 + rawan$v4
rawan

v1 = c(0, 0, 0, 0)
v2 = c(0, 0, 0, 0)
v3 = c(0, 0, 0, 0)
v4 = c(0, 0, 0, 0)
score = c(0, 0, 0, 0)
all = data.frame(v1, v2, v3, v4, score)
for(i in 1:4){
  for(j in 1:4){
    all[i, j] = (ali[i, j] + amal[i, j] + rawan[i, j]) / 3
  }
}
allscore1 = sum(all[1, 1:4])
allscore2 = sum(all[2, 1:4])
allscore3 = sum(all[3, 1:4])
allscore4 = sum(all[4, 1:4])

all$score = c(allscore1, allscore2, allscore3, allscore4)
all


