# Module 9.11 — synthetic data only; not estimates for Iran or any real region
regions <- c("Province_A", "Province_B", "Province_C")
ages <- c("0-14", "15-64", "65+")
standard_pop <- c(20000, 60000, 20000)

# Artificial event counts and population denominators
dat <- expand.grid(region=regions, age=ages, stringsAsFactors=FALSE)
dat$population <- c(30000, 65000, 5000,
                    25000, 68000, 7000,
                    22000, 62000, 8000)
dat$cases <- c(30, 130, 45, 20, 110, 50, 25, 125, 64)
dat$rate <- dat$cases / dat$population * 1e5

# Direct age-standardization: sum(age-specific rates * standard weights)
w <- standard_pop / sum(standard_pop)
asr <- aggregate(rate ~ region, data=dat,
                 FUN=function(x) sum(x * w))
names(asr)[2] <- "age_standardized_rate_per_100k"

# Crude rates use total cases / total population
totals <- aggregate(cbind(cases, population) ~ region, data=dat, sum)
totals$crude_rate_per_100k <- totals$cases / totals$population * 1e5

cat("Crude rates (synthetic):\n")
print(totals)
cat("\nAge-standardized rates (synthetic):\n")
print(asr)

# Example source-alignment table: these are two distinct synthetic data sources.
source_a <- data.frame(region=regions, year=2024, definition="lab-confirmed",
                       measure="reported_cases", value=c(205,180,214))
source_b <- data.frame(region=regions, year=2024, definition="clinical_suspected",
                       measure="reported_cases", value=c(290,250,305))
comparison <- merge(source_a, source_b, by=c("region","year"),
                    suffixes=c("_sourceA","_sourceB"))
comparison$definitions_match <- comparison$definition_sourceA ==
                                comparison$definition_sourceB
cat("\nSource comparison — not directly interchangeable:\n")
print(comparison)

# Important: the standard population is hypothetical and identical for teaching.
# Real analyses must use a justified standard, matched age bands, uncertainty,
# stable boundaries, and source-specific case definitions.
