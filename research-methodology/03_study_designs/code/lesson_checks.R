# داده‌های ساختگی از درس‌های طرح مطالعه. اجرا از ریشهٔ دوره.
cat("M03-L01\n")
contrast <- function(y,n) {
  risk <- y/n
  c(first=risk[1],second=risk[2],difference=risk[1]-risk[2],
    ratio=risk[1]/risk[2],odds_ratio=y[1]*(n[2]-y[2])/(y[2]*(n[1]-y[1])))
}
print(c(prevalence=300/1200,baseline=20/100,incident=12/(100-20),late=45/150))
print(rbind(cohort=contrast(c(80,60),c(1000,2000)),
            cross_sectional=contrast(c(120,60),c(400,400)),
            reminder=contrast(c(24,24),c(120,80))))
print(c(case_control_OR=60*70/(40*30)))
cat("M03-L03\n")
print(contrast(c(36,29),c(50,50)))
print(c(accepted=24/30,declined=(36-24)/(50-30),average=5e6/80,incremental=(5e6-3e6)/(80-70)))
cat("M03-L04\n")
scale_data <- read.csv("16_capstone_project/workshop/scale.csv")
a <- rowMeans(scale_data[c("A1","A2")])
b <- rowMeans(scale_data[c("B1","B2")])
print(data.frame(day=scale_data$day,a,b,difference=a-b))
print(c(per_cage=24/6,cages_per_arm=6/2,wells=3*(4+4),readings=3*(4+4)*2,mean_day=mean(c(-10,-12,1))))
cat("M03-L05\n")
screen <- function(n,p,se,sp) {
  diseased <- n*p
  healthy <- n-diseased
  tp <- diseased*se
  fp <- healthy*(1-sp)
  tn <- healthy*sp
  data.frame(n,p,tp,fp,fn=diseased-tp,tn,ppv=tp/(tp+fp),npv=tn/(tn+diseased-tp))
}
print(screen(200,80/200,72/80,102/120))
x <- screen(c(10000,1000,1000,1000),c(.01,.02,.05,.2),.9,.9)
print(x)
stopifnot(all(round(x$tp)==c(90,18,45,180)),all(round(x$fp)==c(990,98,95,80)))
cat("M03-L06 and M03-L08\n")
print(c(expected=40*.25,observed=16/40,gap=16/40-.25,
        reach=60/100,acceptance=24/60,overall=24/100))
stopifnot(all(a-b==1),isTRUE(all.equal(contrast(c(36,29),c(50,50))[3],c(difference=.14))))
