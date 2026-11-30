#install package to access SSP Cloud
library(aws.s3)
#check 1
Sys.setenv(
  AWS_S3_ENDPOINT = "minio.lab.sspcloud.fr",
  AWS_ACCESS_KEY_ID = "ZKWEADT62STMEDBHY871",
  AWS_SECRET_ACCESS_KEY = "TTsBu+oP7owRgc2hrncKM7iewzp7TSJjqFbFDImb",
  AWS_SESSION_TOKEN = "eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3NLZXkiOiJaS1dFQURUNjJTVE1FREJIWTg3MSIsImF1ZCI6Im1pbmlvLWRhdGFub2RlIiwiYXV0aF90aW1lIjoxNzk2MDYxMDM3LCJhenAiOiJvbnl4aWEiLCJlbWFpbCI6InRhdXNjaGxAYWZkLmZyIiwiZW1haWxfdmVyaWZpZWQiOnRydWUsImV4cCI6MTc5NjY2NTkwMSwiZmFtaWx5X25hbWUiOiJUYXVzY2giLCJnaXZlbl9uYW1lIjoiTHVjYSIsImdyb3VwcyI6WyJVU0VSX09OWVhJQSIsImVzdGVlbSJdLCJpYXQiOjE3OTYwNjEwOTksImlzcyI6Imh0dHBzOi8vYXV0aC5sYWIuc3NwY2xvdWQuZnIvYXV0aC9yZWFsbXMvc3NwY2xvdWQiLCJqdGkiOiJvbnJ0cnQ6ZjJmYTUwY2ItZWVjMy01ZWQ1LWFlNTEtMWJlYTcyYzBkZTA0IiwibG9jYWxlIjoiZnIiLCJuYW1lIjoiTHVjYSBUYXVzY2giLCJvbnl4aWEtdXNlcm5hbWUiOiJ0YXVzY2giLCJwb2xpY3kiOiJzdHNvbmx5LHN0c29ubHkyIiwicHJlZmVycmVkX3VzZXJuYW1lIjoidGF1c2NoIiwic2NvcGUiOiJvcGVuaWQgcHJvZmlsZSBlbWFpbCByZXNvdXJjZTptaW5pbyIsInNpZCI6Ijd1Z25iRldNQk5hMEI1UHZSS0NQT3NxWCIsInN1YiI6IjJhMDI0NGQwLWJlYTktNDBkOC1hNzczLWQ0ZDZlMjAwM2EwZSIsInR5cCI6IkJlYXJlciJ9.pCiCrUV-reQY8Mzu_igktKXEAKZaef8obhoc0jd1bbFUNwtus2Dgb5W0igoCIBZY2GpIZDPlYr4NJ3jpH_fBwQ"
)

library(aws.s3)
get_bucket_df(bucket = "projet-esteem", region = "", max = 10)

BK_USA <- s3read_using(FUN = data.table::fread,
                       object = "Gloria/ESTEEM/ESTEEM_Dynamic/matrices/LATAM_Article/Original/USA/BK_2020.csv",
                       bucket = "projet-esteem",
                       opts = list("region" = ""))
head(BK_USA)