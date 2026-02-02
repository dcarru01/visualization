#Assignment 3 

#Visualization 2 (Toronto Bike Share Ridership Regions)

```
The dataset for my second visualization is accessible at: https://open.toronto.ca/dataset/bike-share-toronto-ridership-data/. I also used a JSON file with information on bike share stations available at: https://tor.publicbikesystem.net/ube/gbfs/v1/en/station_information.

This visualization was created using R with the chorddiag package.

My intended audience is anyone interested in where the majority of Toronto Bike share trips took place in 2023. 

This visualization is attempting to convey where Bike Share Toronto rides are beginning and ending over the course of 2023. This has 2 functions: identify where the majority of rides are taking place (and what areas may need additional bikes/stations) as well as show the most common types of trips between regions.

I originally had broken down the rides by the more granular neighbourhood/area available in the bike station metadata, however this resuted in a confusing and jumbled chart with too many nodes. I instead opted for the simpler 4-way categorization. The advantage of the chord diagram is it shows the size/proportion of rides from individual regions, as well as the degree of connectivity between them. I opted for an interactive version with tooltips to be able to better interpret the meaning behing the edges and nodes. 

The code in the R script provided with this assignment is reproducible and I made an effort to provide comments. Some variations will exist depending on the directory structure of the user, but overall the same plot should be achieved if the same data source is used. Some packages require additional work to install. 

I tried to keep the overall number of nodes low to keep the visualization easy to follow. I opted for a colourblind friendly palette and large node labels to ensure easy readability. I used an interactive view with tooltips to aid interpretations of the data.

Having already looked at the raw number of rides taking place, and showing that it was rising year over year, I wanted to use this visualization to provide a better view of the behaviour of Bike Share users. My aim was to show where the majority of rides are taking place, and where riders were starting from and going to. One of the main aims behind this is to show what areas need further investements in infrastructure, including more stations and more cycling friendly roads.

I decided to break down the data by the 4 regions to keep the visualization simple but impactful. I chose to use the ridership data from 2023 as it was the most recent complete year (the data for 2024 ends in September). I considered either averaging or combining the data over multiple years, but in the end the overall appearance didn't change much and I felt it complicated the overall story and appeal.

The underwater labour provided for this visualization include the Open Data team at the City of Toronto who are responsible for collecting and updating the available data. It also includes the author of the chorddiag package I used (user mattflor on github) who created the tool I used to generate the visualization. Finally, there is some degree of involvement from Toronto Bike Share itself but I am unsure exactly what role they play in collecting/displaying this data.

```
