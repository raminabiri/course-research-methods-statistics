d <- read.csv("15_open_science_tools_ai/code/synthetic.csv")
stopifnot(!anyDuplicated(d$id),!anyNA(d$id),!anyNA(d$runs))
x <- d$matches[d$runs]
print(table(d$runs,d$matches,useNA="ifany"))
print(c(success=length(x),failed=sum(!d$runs),matched=sum(x,na.rm=TRUE)))
if(length(x)) print(c(lower=mean(x %in% TRUE),upper=mean(!(x %in% FALSE)))) else print(NA)
