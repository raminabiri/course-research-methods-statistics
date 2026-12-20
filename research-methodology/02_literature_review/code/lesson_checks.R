# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M02-L01\n")
flow <- function(records,duplicates,screened_out,unavailable,excluded,studies) {
  screened <- records-duplicates
  sought <- screened-screened_out
  assessed <- sought-unavailable
  included <- assessed-excluded
  counts <- c(records,duplicates,screened,screened_out,sought,unavailable,assessed,excluded,included,studies)
  stopifnot(all(counts>=0),all(counts==floor(counts)),included>=studies)
  c(screened=screened,sought=sought,assessed=assessed,included_reports=included,studies=studies)
}
print(rbind(first=flow(620,78,410,8,116,8),second=flow(160,32,98,3,18,7)))
print(c(retained_pairs=85-78,screened=60+45-15))
cat("M02-L04\n")
observed <- c(27,28)
known <- c(35,48)
missing <- 50-known
print(data.frame(observed,known,missing,rate=observed/known))
difference <- function(a,b) (observed[1]+a-observed[2]-b)/50
print(c(complete_case=27/35-28/48,lower=difference(0,2),upper=difference(15,0)))
cases <- expand.grid(offer=0:missing[1],usual=0:missing[2])
cases$diff <- with(cases,difference(offer,usual))
print(range(cases$diff))
stopifnot(nrow(cases)==48,min(cases$diff)==-.06,max(cases$diff)==.28)
