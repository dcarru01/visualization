library(devtools)
library(opendatatoronto)
library(tidyverse)
library(janitor)
library(chorddiag)

setwd("C:/Users/dunca/DSI_Work/visualization/02_activities/assignments/assignment_3")

#Getting info on Toronto Bike Share stations; looking at region of the stations

#Download and parse JSON into lists
download.file("https://tor.publicbikesystem.net/ube/gbfs/v1/en/station_information", 
                               destfile = "bike_stations.json")

bike_stations_raw <- jsonlite::read_json("bike_stations.json")

bike_stations_l <- bike_stations_raw$data$stations

#Get region information
bike_station_groups <- (map_depth(bike_stations_l, 1, "groups"))

west_stations <- grep("\"West\"", bike_station_groups)
east_stations <- grep("\"East\"", bike_station_groups)
north_stations <- grep("\"North\"", bike_station_groups)
south_stations <- grep("\"South\"", bike_station_groups)

#Make dataframe with region info
bike_stations_df <- data.frame(station_id = unlist(map_depth(bike_stations_l, 1, "station_id")),
                            name = unlist(map_depth(bike_stations_l, 1, "name"))) %>%
  rowid_to_column() %>%
  mutate(Region = case_when(rowid %in% west_stations ~ "West",
                            rowid %in% east_stations ~ "East",
                            rowid %in% north_stations ~ "North",
                            rowid %in% south_stations ~ "South",
                            TRUE ~ NA)) %>%
  select(!rowid) %>%
  filter(!is.na(Region))

#Get ridership data from Bike Share in 2023
#Source: https://open.toronto.ca/dataset/bike-share-toronto-ridership-data/

#At this stage we don't care about the month so we are going to amalgamate all of it into a single dataframe
#We only need to keep a trip ID, start station and end station

ridership_files <- list.files("data/bikeshare-ridership-2023/", ".csv", full.names = T)

bike_rides_raw <- map_dfr(ridership_files, read.csv, .id = "source_file") %>%
  select(ID = Trip.Id, Start_station = Start.Station.Id, End_station = End.Station.Id)

#Assign region of start and end for each trip
bike_rides_df <- bike_rides_raw %>% 
  filter(Start_station %in% bike_stations_df$station_id & End_station %in% bike_stations_df$station_id) %>%
  mutate(Start_region = case_when(Start_station %in% bike_stations_df$station_id[bike_stations_df$Region == "North"] ~ "North",
                                   Start_station %in% bike_stations_df$station_id[bike_stations_df$Region == "South"] ~ "South",
                                   Start_station %in% bike_stations_df$station_id[bike_stations_df$Region == "East"]  ~ "East",
                                   Start_station %in% bike_stations_df$station_id[bike_stations_df$Region == "West"] ~ "West",
                                   TRUE ~ NA)) %>%
  mutate(End_region = case_when(End_station %in% bike_stations_df$station_id[bike_stations_df$Region == "North"] ~ "North",
                                End_station %in% bike_stations_df$station_id[bike_stations_df$Region == "South"] ~ "South",
                                End_station %in% bike_stations_df$station_id[bike_stations_df$Region == "East"]  ~ "East",
                                End_station %in% bike_stations_df$station_id[bike_stations_df$Region == "West"] ~ "West",
                                TRUE ~ NA))

#Count the number of strips starting and ending in each region
trip_regions <- bike_rides_df %>%
  count(Start_region, End_region) 

#Convert to matrix
trip_regions_m <- trip_regions %>%
  pivot_wider(id_cols = Start_region, names_from = End_region, values_from = n) %>%
  t() %>%
  row_to_names(row_number = 1) %>%
  as.matrix()

trip_regions_m <- apply(trip_regions_m, 2, as.numeric)

#Create interactive chord diagram
trip_region_viz <- chorddiag(trip_regions_m,
                             tooltipGroupConnector = " to ",
                             tooltipUnit = " rides",
                             groupnamePadding = 50,
                             groupnameFontsize = 24,
                             groupPadding = 3,
                             ticklabelFontsize = 12)

trip_region_viz
#Save chord diagram
htmlwidgets::saveWidget(trip_region_viz, "viz2_bikeshare_chord.html")
