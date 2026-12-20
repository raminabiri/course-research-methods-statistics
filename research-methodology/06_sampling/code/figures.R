# از ریشهٔ دوره اجرا شود. ورودی‌ها از سناریوهای ساختگی درس‌های نمونه‌گیری‌اند.
source("06_sampling/code/sampling.R")
set.seed(2026)
cat("M06-L01\n")
frame <- 1100-60-40
print(c(coverage=800/1000,selected=200/800,response=150/200,
        frame=frame,frame_coverage=frame/1200,known=160/200,missing_frame=1200-frame))
cat("M06-L02\n")
print(systematic_ids(120,12,6))
print(systematic_ids(120,30,2))
print(systematic_ids(103,10,0))
# همهٔ آغازها را یک بار می‌آزماییم. ورودی تابع از صفر آغاز می‌شود.
evening <- rep(seq_len(10)<=3,100)
ids <- sapply(0:9,function(u) systematic_ids(1000,100,u))
fraction <- apply(ids,2,function(i) mean(evening[i]))
print(data.frame(start=1:10,fraction))
stopifnot(all(tabulate(ids,1000)==1),mean(fraction)==mean(evening))
print(c(overall=mean(evening),design_mean=mean(fraction),design_sd=sqrt(mean((fraction-mean(fraction))^2))))
png("06_sampling/assets/figures/systematic.png",width=1100,height=520,res=125)
par(mar=c(4,5,2,1),las=1)
plot(1:10,100*fraction,type="n",xlab="Starting position",ylab="",ylim=c(-4,108),
     xaxt="n",yaxt="n",bty="n")
axis(1,1:10)
axis(2,c(0,30,100),c("0%","30%","100%"))
abline(h=100*mean(evening),lty=2,lwd=2,col="#b44b12")
text(7,38,"Population share",col="#943907")
segments(1:10,0,1:10,100*fraction,col="#99cfc4",lwd=5)
points(1:10,100*fraction,pch=19,cex=1.6,col="#006856")
invisible(dev.off())
sizes <- c(5000,3000,2000)
spread <- c(10,20,30)
print(rbind(raw=400*sizes*spread/sum(sizes*spread),
            neyman=allocate_counts(400,sizes,spread),
            proportional=allocate_counts(400,sizes)))
pop <- c(800,200)
base <- pop/50
print(c(equal=mean(c(60,80)),weighted=weighted.mean(c(60,80),base),
        raw=mean(c(35,20)/50),adjusted=weighted.mean(c(35,20)/50,base)))
cat("M06-L04\n")
print(weighted.mean(c(10,20),c(1,3)))
pi2 <- c(4/20*10/100,3/10*20/100,3/10*20/200)
print(data.frame(inclusion=pi2,weight=1/pi2))
known <- c(40,25)
positive <- c(28,10)
missing <- 50-known
adjusted <- base/(known/50)
lo <- sum(base*positive)
extra <- sum(base*missing)
print(data.frame(base,known,positive,missing,adjusted))
print(c(known_positive=lo,unknown=extra,lower=lo/sum(pop),
        adjusted=sum(positive*adjusted)/sum(known*adjusted),upper=(lo+extra)/sum(pop)))
village <- c(100,200,300)
print((village/sum(village))*(10/village))
m <- c(20,10,20,40,10)
icc <- c(.04,.04,.03,.05,.05)
deff <- 1+(m-1)*icc
print(data.frame(m,icc,deff))
invite <- ceiling(385*1.5/.8)
print(c(effective=600/deff[1],effective_small=600/deff[2],invite=invite,short_capacity=floor(invite/20)*20,clusters=ceiling(invite/20),
        full=20*ceiling(invite/20)))
cat("M06-L07 and M06-L08\n")
print(c(donors=12,readings=12*3*2,samples=12*2,paired_readings=12*2*2,consent=50/80))
stopifnot(frame==1000,lo==488,extra==260,sum(positive*adjusted)==640,
          sum(known*adjusted)==1000,invite==722,all(allocate_counts(400,sizes,spread)==c(118,141,141)))
