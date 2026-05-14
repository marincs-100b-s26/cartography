library(sf)
library(readr)
library(dplyr)

gbif_csv <- "data/0016955-260507073636908.csv"

obs <- read_tsv(gbif_csv, show_col_types = FALSE) |>
  filter(!is.na(decimalLatitude), !is.na(decimalLongitude)) |>
  mutate(
    gbifID = as.character(gbifID),
    eventDate = as.character(eventDate)
  ) |>
  select(
    gbifID, species, eventDate, day, month, year,
    decimalLatitude, decimalLongitude,
    coord_unc = coordinateUncertaintyInMeters,
    country = countryCode,
    state = stateProvince,
    locality,
    basis = basisOfRecord,
    recordedBy, license
  )

obs_sf <- st_as_sf(obs, coords = c("decimalLongitude", "decimalLatitude"), crs = 4326)

st_write(obs_sf, "whale_obs.shp", delete_dsn = TRUE)

message("Wrote ", nrow(obs_sf), " features to whale_obs.shp")
