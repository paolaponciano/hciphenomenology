library(bibliometrix)

S <- convert2df("csvscopus.csv", dbsource = "scopus", format = "csv")

W <- convert2df("savedrecs.txt", dbsource = "wos", format = "plaintext")

U <- mergeDbSources(S, W, remove.duplicated = TRUE)

write.table(U, "hciphenom.csv", sep = ";", row.names = FALSE)

P <- U[,c("DI", "PY", "AU", "TI", "SO", "DT", "DE", "TC")]
write.table(P, "hcireduz.csv", sep = ";", row.names = FALSE)

Res <- biblioAnalysis(U)

DS <- summary(object = Res, k = 30)

plot (Res, k = 30)

biblioshiny()





