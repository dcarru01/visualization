#Assignment 3 

#Visualization 1 (Toronto Bike Share Monthly Ridership (2020-2024))

```
The dataset for my first visualization is accessible at: https://open.toronto.ca/dataset/bike-share-toronto-ridership-data/.

This visualization was created using Python with a combination of matplotlib and seaborn.

My intended audience is broadly anyone interested in how ridership has grown with Toronto Bike share over the years. In a more specific sense, this is aimed at helping people interested in discussing the value/usage of the Toronto Bike Share program at either an individual or government/policy level.

This visualization is attempting to convey how ridership using the Toronto Bike Share program has grown steadily year over year. The intended purpose is to convey that this is a useful program worth continuing to support. The secondary purpose is to show how ridership changes throughout the year (peaking in summer as would be expected), but remains high during Winter. This highlights the continued use of cycling as a mode of transportation during the winter months. 

I tried to keep the design as minimalistic and simple as possible while still making it accessible. I opted for a simple line graph and a familiar option for the X-axis (writing out abbreviations for the month rather than using numbers). I experimented with other options, including a grouped bar plot, but found the simplicity of the line plot did the best job of conveying the data.

The code in the jupyter notebook provided with this assignment is reproducible and I made an effort to provide comments. Some variations will exist depending on the directory structure of the user, but overall the same plot should be achieved if the same data source is used.

I used a simple design, chose a colourblind friendly palette, and used line markers to help differentiate the lines in case the colours were difficult to distinguish. I also tried to adjust the line and marker size to make them easy to see.

I hope that this visualization will provide support for individuals that use Toronto Bike Share, and provide a case for communities to invest in cycling infrastructure. 

I chose to include the ridership from 2020-2024 for 2 reasons: it represents a nice, contained 5-year period which avoids overwhelming the plot with too many lines. There was also a switch in the way that Toronto Bike Share reports its data from 2020 onward, with previous years providing data according to quarter instead of by month. While it would have been possible to harmonize the data, it felt like a natural breaking point while also preserving the simplicity and efficacy of the plot.

The underwater labour provided for this visualization include the Open Data team at the City of Toronto who are responsible for collecting and updating the available data. It also includes the authors and designers of Seaborn and matplotlib for creating the tools and palettes used to create the plot. Finally, there is some degree of involvement from Toronto Bike Share itself but I am unsure exactly what role they play in collecting/displaying this data.

```
