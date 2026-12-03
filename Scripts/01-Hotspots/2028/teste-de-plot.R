## Let's create a test script so we can see a basic plot of roadkill events.
## First, we have to install and call the required packages.

install.packages("ggplot2")
library(ggplot2)

## Then, we change the item 'teste' so it understand the first line as a header.
## If you've ran the previous script from this version, this step is not necessary.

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

## Next, we run a basic script to plot the 'teste' item we created before.

ggplot(data = teste, aes(x = factor(Segmento), y = Eventos)) +
  geom_col(fill = "steelblue", width = 0.7) +
  scale_y_continuous(
    limits = c(0, 2),
    breaks = 0:2,
    expand = expansion(mult = c(0, 0.05))
  ) +
  labs(
    x = "Segmento",
    y = "Eventos",
    title = "Eventos por Segmento"
  ) +
  theme_minimal()