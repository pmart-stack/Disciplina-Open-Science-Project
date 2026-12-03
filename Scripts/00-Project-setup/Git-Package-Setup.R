## Package installation

libs <- c("usethis", "devtoos", "gitcreds")
if (!requireNamespace(libs, quietly = TRUE)){
  install.packages(libs)
}

## Github integration steps - Configures Git with the main Project account.
## Following that, starts PAT (personal access token) generation.

library(usethis)
library(gitcreds)

use_git_config(user.name = "pmart-stack", user.email = "pablonmartins@gmail.com")

create_github_token()

## Once token is generated in your browser, you can run the next line.

gitcreds::gitcreds_set()