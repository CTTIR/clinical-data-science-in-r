a <- survival::lung
b <- survival::pbc
z <- nlme::Orthodont
visits <- xtabs(~ Subject + age, z)
stopifnot(!anyDuplicated(b$id), all(visits <= 1))
result <- data.frame(
  Study = c("lung", "pbc", "Orthodont"),
  Rows = c(nrow(a), nrow(b), nrow(z)),
  Participants = c(nrow(a), length(unique(b$id)), nrow(visits)),
  Included = c(sum(complete.cases(a[c("time", "status", "ph.ecog")])),
               sum(complete.cases(b[c("trt", "bili")])),
               sum(rowSums(visits[, c("8", "14")]) == 2))
)
result$Excluded <- result$Participants - result$Included
write.csv(result, "results.csv", row.names = FALSE)
print(result)
png("comparison.png", width = 1680, height = 870, res = 175,
    bg = "#f4f7f8", pointsize = 12)
par(mar = c(4, 5, 3, 1), las = 1, fg = "#355670",
    col.lab = "#153451", col.axis = "#355670", col.main = "#153451",
    bty = "l", mgp = c(2.8, .75, 0))
ink <- c("#126577", "#be5429", "#5847a3")
m <- t(as.matrix(result[c("Participants", "Included")]))
barplot(m, names.arg = result$Study, col = ink[1:2], border = NA,
        beside = TRUE, ylab = "People", main = "Eligibility for each comparison",
        legend.text = rownames(m), args.legend = list(bty = "n", x = "topright"))
invisible(dev.off())
