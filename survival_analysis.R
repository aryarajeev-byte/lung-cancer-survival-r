library(survival)
head(lung)
dim(lung)
df<-lung
df$status_bin<-ifelse(df$status==2,1,0)
table(old=df$status,new=df$status_bin)
colSums(is.na(df[,c("time","status_bin","age","sex")]))
summary(df[,c("time","age")])
table(df$sex)
table(df$status_bin,useNA = "ifany")

library(survival)
km_fit<-survfit(Surv(time,status_bin)~1,data=df)
print(km_fit)
summary(km_fit,times=c(100,200,300,500))
plot(km_fit,xlab="Follow-up Time(Days)",ylab="Survival Probability",main="Kaplan-Meier Survival Curve(Lung Cancer",conf.int=TRUE,
     mark.time=TRUE)

df$sex_f<-factor(df$sex,levels=c(1,2),labels = c("Male","Female"))
km_sex<-survfit(Surv(time,status_bin)~sex_f,data = df)
plot(km_sex,xlab="Follow-up Time(Days)",ylab="Survival P robability",main="Survival by Sex",col=c("blue","red"),lwd=2)
legend("topright",legend=c("Male","Female"),col=c("blue","red"),lwd=2)


logrank_result<-survdiff(Surv(time,status_bin)~sex_f,data=df)
print(logrank_result)

cox_fit<-coxph(Surv(time,status_bin)~sex_f+age,data=df)
summary(cox_fit)

ph_test<-cox.zph(cox_fit)
print(ph_test)


df_ecog <- subset(lung, !is.na(ph.ecog))

df_ecog$status_bin <- ifelse(df_ecog$status == 2, 1, 0)
df_ecog$sex_f <- factor(df_ecog$sex, levels = c(1, 2), labels = c("Male", "Female"))
df_ecog$ecog_f <- factor(df_ecog$ph.ecog)


cox_fit2 <- coxph(Surv(time, status_bin) ~ sex_f + age + ecog_f, data = df_ecog)

summary(cox_fit2)
cox.zph(cox_fit2)

0