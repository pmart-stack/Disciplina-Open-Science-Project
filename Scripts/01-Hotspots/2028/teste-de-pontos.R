## This is just a folder organization script example.
## This script is used to reference a project file using the 'here' command.
## We make sure the item 'teste' understands the first line as a header.

teste <- read.table(
  here::here(
    "Dados",
    "Dados-Originais",
    "02-Planilhas-Atropelamento",
    "2028",
    "Teste-Atrop.txt"
  ),
  header = TRUE
)