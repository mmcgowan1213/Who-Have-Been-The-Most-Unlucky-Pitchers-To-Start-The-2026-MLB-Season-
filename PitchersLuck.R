library(tidyverse)
library(ggrepel)

UnluckyPitchers <- read.csv("Documents/40IP-Unlucky.csv")

MostUnlucky <- UnluckyPitchers %>% 
  select(Player, ERA, FIP, BAbip) %>% 
  mutate(Unlucky = (ERA - FIP)) %>% 
  filter(Unlucky >= .5)
  
ggplot(MostUnlucky, aes(x = reorder(Player, Unlucky),
                        y = Unlucky,
                        fill = Unlucky)) +
  geom_col() +
  coord_flip() +
  labs(x = "Pitcher",
       y = "Luck Gap (ERA - FIP)",
       title = "Who Is The Most Unlucky Pitcher To Start The Season",
       subtitle = "2026 MLB Regular Season | Min. 40+ Innings Pitched") +
  theme_minimal()

ggplot(MostUnlucky, aes(x = BAbip,
                        y = Unlucky)) +
  geom_point(aes(color = Unlucky)) +
  geom_text_repel(aes(label = Player)) +
  geom_smooth(method = "lm") +
  labs(x = "BABIP",
       y = "Luck Gap (ERA - FIP)",
       title = "Does BABIP Correlate To How Unlucky a Pitcher Is?",
       subtitle = "2026 MLB Regular Season | Min. 40 Innings Pitched") +
  theme_minimal() +
  theme(legend.position = "none")