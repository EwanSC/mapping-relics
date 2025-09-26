# location of movable relics and relics in spatium mythicum
# according to Pausanias
## Preparing MANTO data for cleaning

library(sqldf)
library(readr)
library(dplyr)
library(sf)

moveable_relics <- read_csv("data/movable_relics_in_pausanias_MANTO.csv")
View(moveable_relics)

moveable_relics_filtered <- sqldf("Select Distinct 
                               relic_name,
                               place_where_survives,
                               place_where_survives_geometry,
                               place_where_survives_pleiades,
                               place_where_survives_in
                               FROM moveable_relics
                               WHERE place_where_survives NOT LIKE '%🏺%'")
View(moveable_relics_filtered)

# clean rows with double-ups (after manual check)
moveable_relics_for_cleaning <- moveable_relics_filtered[-c(21,23,36,40,60,64,76,83,84,91,134,140,142),]
View(moveable_relics_for_cleaning)

write.csv(moveable_relics_for_cleaning,
          file = "output_data/moveable_relics_for_cleaning.csv")

# Manual editing required
## load it back in /2.mapping-relics-maps.R

# now for mapping relics and spatium mythicum
## load data from MANTO (with new column names)
sm_relics <- read_csv("data/relics_in_spatium_mythicum.csv")
View(sm_relics)

# remove all ties between relics and agents, collectives, and constellations
sm_relics_filtered <- sqldf("Select *
                            FROM sm_relics
                            WHERE entity_type = 'Object'
                            OR entity_type = 'Place'
                            OR entity_type = 'Landmark'")

View(sm_relics_filtered)

# clean rows with double-ups (after manual check)
## working out done manually as preserved 
## in spat_myth_relics_manually_cleaned.csv

sm_relics_manually_cleaned <- read_csv("output_data/spat_myth_relics_manually_cleaned.csv")
View(sm_relics_manually_cleaned)

sm_relics_for_cleaning <- sm_relics_manually_cleaned %>% filter(delete == 2)
View(sm_relics_for_cleaning)

write.csv(sm_relics_for_cleaning,
          file = "output_data/sm_relics_for_cleaning.csv")

# Manual editing required
## load it back in /2.mapping-relics-maps.R