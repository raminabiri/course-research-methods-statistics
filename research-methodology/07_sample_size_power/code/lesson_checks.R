# از ریشهٔ دوره اجرا کنید. ورودی‌ها فرض‌های ساختگی درس‌های ماژول حجم نمونه‌اند.
# M07-L01
z <- qnorm(.975)
b <- qnorm(.80)
means <- function(s,delta) ceiling(power.t.test(sd=s,delta=delta,power=.80,
  sig.level=.05,type="two.sample",alternative="two.sided")$n)
n <- means(10,5)
complete <- ceiling(1.96^2*.25/.08^2)
print(c(normal=ceiling(2*((z+b)*10/5)^2),t=n,invite=ceiling(n/.85),
        total=2*ceiling(n/.85),complete=complete,invite85=ceiling(complete/.85),
        invite75=ceiling(complete/.75)))
grid_means <- outer(c(9,10,12),c(5,8),Vectorize(means))
dimnames(grid_means) <- list(sd=c(9,10,12),delta=c(5,8))
print(grid_means)
# M07-L02
raw <- 1.96^2*.30*.70/.05^2
finite <- function(n) n/(1+(n-1)/2000)
print(c(raw=raw,finite=finite(raw),need=ceiling(finite(raw)),
        premature=finite(ceiling(raw)),premature_need=ceiling(finite(ceiling(raw))),
        conservative=ceiling(1.96^2*.25/.05^2),mean_n=ceiling((1.96*15/2)^2)))
print(c(se100=sqrt(.25/100),se400=sqrt(.25/400),se_mean=3/sqrt(100),
        margin_mean=1.96*3/sqrt(100)))
# M07-L03
paired <- power.t.test(delta=3,sd=8,power=.8,type="paired")$n
prop <- function(p) power.prop.test(p1=.30,p2=p,power=.8)$n
print(c(paired_normal=ceiling((8*(z+b)/3)^2),paired_t=paired,
        pairs=ceiling(paired),prop15=ceiling(prop(.15)),prop08=ceiling(prop(.22))))
cluster <- function(base,size,icc,retention) {
  de <- 1+(size-1)*icc
  complete <- ceiling(base*de)
  invite <- ceiling(complete/retention)
  groups <- ceiling(invite/size)
  c(de=de,complete=complete,invite=invite,clusters=groups,enrol=size*groups)
}
print(rbind(cluster(n,25,.02,.90),cluster(200,20,.03,1),cluster(200,20,.06,1)))
# M07-L04
events <- ceiling((z+b)^2/(.5*.5*log(.70)^2))
cases <- ceiling(z^2*.9*.1/.05^2)
cohort <- read.csv("16_capstone_project/workshop/cohort.csv")
stopifnot(!anyDuplicated(cohort$id),all(cohort$event %in% 0:1))
print(c(events=events,rate40=ceiling(events/.4),rate30=ceiling(events/.3),
        cases=cases,positive_target=ceiling(cases/.2),negative_target=ceiling(cases/.8),
        cohort=nrow(cohort),observed=sum(cohort$event),rate10=60/.1))
# M07-L06 and M07-L07
print(c(prediction=80/.10,event_fraction=50/500,events_per_parameter=50/15,
        pilot=15/20,enrol75=ceiling(120/(15/20)),enrol60=ceiling(120/.60)))
stopifnot(n==64,complete==151,ceiling(finite(raw))==278,
          ceiling(finite(ceiling(raw)))==279,ceiling(paired)==58,
          ceiling(prop(.15))==121,events==247,cases==139,
          nrow(cohort)==80,sum(cohort$event)==58)
# احتمال رسیدن هم‌زمان به شمار لازم در هر دو گروه
both <- function(n,p=.2,target=cases) {
  ifelse(n<2*target,0,pbinom(n-target,n,p)-pbinom(target-1,n,p))
}
N <- ceiling(cases/.2)
goal <- .90
grid <- N:(2*N)
first <- min(grid[both(grid)>=goal])
print(c(previous=first-1,expected=N*.2,probability=both(N),goal=goal,first=first,
        previous_probability=both(first-1),first_probability=both(first)))
print(c(need80=80/.8,wrong=80*1.2,expected_wrong=80*1.2*.8,
        params=(4-1)+2+3,raw_complete=1.96^2*.25/.08^2,
        raw_invite=151/.85,rounded_hazard=4*(2.8/log(.70))^2))
stopifnot(both(first-1)<goal,both(first)>=goal)
