# Mapping Municipal Global Connectivity in Mexico, 2000–2018

*Preliminary Dissertation Research | Andrea Fuentes*

## Research Motivation

This coding sample is part of a larger research project that will likely culminate in my MSc dissertation at LSE. I use distances from important points of international connectivity – freight border crossings, passenger border crossings, and maritime ports – to construct a municipal-level index of global connectivity across Mexico.

## Geospatial Data Preparation (QGIS)

For this, I created a QGIS project with municipal centroids derived from INEGI’s municipal boundaries and plotted maritime ports identified in the World Port Index (WPI), as well as economic and social border crossings identified using the U.S. Bureau of Transportation Statistics’ Border Crossing/Entry Data.

Given limitations in the availability of comparable historical infrastructure data, I divided the analysis into three periods:

- 2000–2006
- 2007–2012
- 2013–2018

Each combination of period and infrastructure type constitutes a separate spatial layer, resulting in nine layers. I then calculated the straight-line distance between each municipal centroid and its nearest eligible point of connectivity in each category.

## Index Construction (Stata)

I then exported these distances into Stata, where I cleaned and merged the datasets using unique municipal identifiers, reshaped them into long format, and constructed a municipal-level panel.

I normalized the distances into accessibility scores between zero and one using min-max normalization across municipalities and periods, with higher scores indicating greater connectivity. I then constructed two equally weighted measures: a baseline Municipal Global Connectivity Index (MGCI), incorporating maritime ports and freight crossings, and an extended index additionally incorporating passenger border crossings. This distinction allows me to differentiate commercial connectivity from a broader measure of international connectivity.

My current specification captures changes in the availability and geographic distribution of connectivity, rather than its usage. Maintaining this dimension will allow me to eventually incorporate historical freight and passenger volumes, for which I have obtained data.

## Broader Research Objectives

This exercise is the preliminary data preparation for a larger project examining how Mexican municipalities’ public finances responded to the 2008–2009 global financial crisis according to their degree of pre-crisis exposure to international commercial and labor markets.

Mexico’s centralized fiscal system, in which municipalities depend heavily on federal transfers, provides a unique context to study the extent to which fiscal federalism absorbed or transmitted economic shocks across municipalities.

## Limitations and Future Extensions

I recognize several limitations of my current approach, especially the distinction between geographic accessibility and actual international market exposure.

I considered Duran Vanegas’ (2025) approach of using historical highway networks to calculate least-cost distances between Mexican municipalities and US ports of entry. However, the availability of comparable historical transportation data makes this difficult to implement reliably across my periods of interest.

Additionally, geometric centroids may fall outside municipal boundaries in municipalities with irregular or multipart geometries. Future iterations may consider population-weighted centroids as an alternative.

I am currently discussing alternative measures of trade exposure and identification strategies with my dissertation supervisor.

## Replication and Repository Contents

The accompanying Stata do-file reproduces the index construction from the nine municipal distance datasets generated in QGIS.

- `global_connectivity.do`: Stata code for data cleaning, merging, restructuring, normalization, and index construction.
- `Data Preparation/`: Municipal distance datasets generated in QGIS.
- `Mexico_Trade_Connectivity.PNG`: Visualization of the geospatial data.
- **QGIS project and GeoPackage:** Available for download under the Releases section of this repository.

To reproduce the index, download the repository, set the working directory in Stata to the appropriate local folder, adjust any necessary file paths, and run the accompanying do-file.

To explore the geospatial data, download and extract the QGIS project package from Releases. Open the `.qgz` file in QGIS, keeping the accompanying `.gpkg` file in the same directory.

This exercise also builds on my previous research with Professor David Lindstrom at Brown University, which involved cleaning and restructuring large quantities of municipal-level data in preparation for econometric analysis.

## References and Data Sources

- Bureau of Transportation Statistics. *Border Crossing/Entry Data.*
- National Geospatial-Intelligence Agency. *World Port Index.*
- INEGI. *Marco Geoestadístico.*
- Duran Vanegas, J. (2025). "Spatial Equilibrium and the Regional Effects of Trade Liberalization: Evidence from Mexico."
- Feler, L., and Senses, M. Z. (2017). "Trade Shocks and the Provision of Local Public Goods." *American Economic Journal: Economic Policy*, 9(4), 101–143.

---

**Software:** QGIS and Stata

**Project status:** Ongoing dissertation research

**Affiliation:** London School of Economics and Political Science
