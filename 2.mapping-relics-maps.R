# location of movable relics and relics in spatium mythicum
# according to Pausanias
# last edit: 15/09/2025
## Mapping cleaned data
## Run /1.mapping-relics-data.R to understand initial cleaning process

library(readr)
library(sf)
library(ggplot2)
library(dplyr)
library("rnaturalearthdata")
library("rnaturalearth")
library("rnaturalearthhires")
library(ggrepel)
library("ggspatial")

# import and prepare data for moved relics
## get data
moveable_relics_to_map <- read_csv("output_data/moveable_relics_for_mapping.csv")

## get number of relics moved
moveable_relics_n <- count(moveable_relics_to_map)

## prepare cleaned data for mapping
### omitting irrelevant columns, ordering correctly, creating geometry
mappable_moveable_relics <- na.omit(moveable_relics_to_map %>%
                                      select(place_where_survives,
                                             longitude,
                                             latitude) %>%
                                      group_by(place_where_survives) %>%
                                      count(place_where_survives,
                                            longitude,
                                            latitude) %>%
                                      arrange(desc(n)))

write.csv(mappable_moveable_relics,
          file = "output_data/moveable_relics_counted.csv")

mappable_moveable_relics_ll <- st_as_sf(mappable_moveable_relics,
                                        coords = c("longitude",
                                                   "latitude"),
                                        remove = FALSE,
                                        crs = 4326, agr = "constant")

# plot
## download rnaturalearthhires
world <- ne_countries(scale = "large", returnclass = "sf")

## map data
ggplot() + 
  geom_sf(data = world, color = "#d7d7d7", fill = "#d7d7d7") + 
  geom_sf(data = mappable_moveable_relics_ll, aes(size = n),
          alpha=1, shape = 1, colour = "red") +
  scale_size_continuous(breaks = c(1, 5, 10)) +
  labs(size = "Density of Relics", 
       caption = paste("n = ",
                       moveable_relics_n$n,
                       sep = "",
                       ". Data from MANTO (CC-BY).\n",
                       "World = rnaturalearth (CC0). Geometry = Pleiades (CC-BY).\n")) +
  coord_sf(default_crs = st_crs(4326), xlim = c(12.5, 30), ylim = c(34.5, 42)) +
  annotation_north_arrow(location = "tr",which_north = "true", 
                         pad_x = unit(0.2, "cm"), pad_y = unit(0.2, "cm"),
                         style = north_arrow_fancy_orienteering,width = unit(1.5, "cm"), 
                         height = unit(1.5, "cm")) +
  annotation_scale() +
  theme_void()

ggsave("output_images/pausanias_moveable_relics_dpi_300.JPEG",
       dpi = 300)

# import and prepare data for relics in sm
## get data
sm_relics_to_map <- read_csv("output_data/sm_relics_for_mapping.csv")

## get number of relics moved
sm_relics_n <- count(sm_relics_to_map)

## prepare data
mappable_sm_relics <- na.omit(sm_relics_to_map %>%
                                select(place_name,
                                       longitude,
                                       latitude) %>%
                                group_by(place_name) %>%
                                count(longitude,
                                      latitude) %>%
                                arrange(desc(n)))

write.csv(mappable_sm_relics,
          file = "output_data/sm_relics_counted.csv")

mappable_sm_relics_ll <- st_as_sf(mappable_sm_relics,
                                  coords = c("longitude",
                                             "latitude"),
                                  remove = FALSE,
                                  crs = 4326, agr = "constant")


## map data
ggplot() + 
  geom_sf(data = world, color = "#d7d7d7", fill = "#d7d7d7") + 
  geom_sf(data = mappable_sm_relics_ll, aes(size = n),
          alpha=1, shape = 1, colour = "red") +
  scale_size_continuous(breaks = c(1, 5, 10)) +
  labs(size = "Density of Relics", 
       caption = paste("n = ",
                       sm_relics_n$n,
                       sep = "",
                       ". Data from MANTO (CC-BY).\n",
                       "World = rnaturalearth (CC0). Geometry = Pleiades (CC-BY).\n")) +
  coord_sf(default_crs = st_crs(4326), xlim = c(12.5, 30), ylim = c(34.5, 42)) +
  annotation_north_arrow(location = "tr",which_north = "true", 
                         pad_x = unit(0.2, "cm"), pad_y = unit(0.2, "cm"),
                         style = north_arrow_fancy_orienteering,width = unit(1.5, "cm"), 
                         height = unit(1.5, "cm")) +
  annotation_scale() +
  theme_void()

ggsave("output_images/pausanias_spatium_mythicum_dpi_300.JPEG",
       dpi = 300)