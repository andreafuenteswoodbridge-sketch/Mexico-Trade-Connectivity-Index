* Mexican Municipality Global Connectivity Index *
* Mexico, 2000-2018 *
* Fuentes, Andrea Preliminary Data *

*prepare data*
clear all
set more off

cd "Data Preparation"
capture log close
log using "trade connectivity log", text replace

* panel data *
import delimited "port_00_06.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist port1
save "port1.dta", replace

import delimited "port_07_12.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist port2
save "port2.dta", replace

import delimited "port_13_18.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist port3
save "port3.dta", replace

import delimited "eport_00_06.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist eport1
save "eport1.dta", replace

import delimited "eport_07_12.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist eport2
save "eport2.dta", replace

import delimited "eport_13_18.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist eport3
save "eport3.dta", replace

import delimited "sport_00_06.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist sport1
save "sport1.dta", replace

import delimited "sport_07_12.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist sport2
save "sport2.dta", replace

import delimited "sport_13_18.csv", clear case(lower)
keep cvegeo hubdist
destring cvegeo hubdist, replace
rename hubdist sport3
save "sport3.dta", replace

browse

* Merge *
use "port1.dta", clear
merge 1:1 cvegeo using "port2.dta"
assert _merge == 3
drop _merge

* merge all *
merge 1:1 cvegeo using "port3.dta", assert(match) nogen

merge 1:1 cvegeo using "eport1.dta", assert(match) nogen
merge 1:1 cvegeo using "eport2.dta", assert(match) nogen
merge 1:1 cvegeo using "eport3.dta", assert(match) nogen

merge 1:1 cvegeo using "sport1.dta", assert(match) nogen
merge 1:1 cvegeo using "sport2.dta", assert(match) nogen
merge 1:1 cvegeo using "sport3.dta", assert(match) nogen

browse
isid cvegeo

* reshape *
reshape long port eport sport, i(cvegeo) j(period)
label define periods 1 "2000-2006" 2 "2007-2012" 3 "2013-2018"

label values period periods
xtset cvegeo period

count
browse

summarize port eport sport

correlate port eport sport

*normalize*
egen double min_port = min(port)
egen double max_port = max(port)

gen double a_port = 1 - (port - min_port)/(max_port - min_port)

egen double min_eport = min(eport)
egen double max_eport = max(eport)
gen double a_eport = 1 - (eport - min_eport)/(max_eport - min_eport)

egen double min_sport = min(sport)
egen double max_sport = max(sport)
gen double a_sport = 1 - (sport - min_sport)/(max_sport - min_sport)

summarize a_port a_eport a_sport

drop min_port max_port min_eport max_eport min_sport max_sport

gen double mgci = (a_port + a_eport)/2

gen double mgci_extended = (a_port + a_eport + a_sport)/3

summarize mgci mgci_extended
correlate mgci mgci_extended

correlate mgci mgci_extended

browse

*save*
capture drop cvegeo_text
gen str5 cvegeo_text = string(cvegeo, "%05.0f")

save "trade_connectivity_panel.dta", replace

*GIS-ready*
preserve

keep cvegeo_text period mgci mgci_extended

reshape wide mgci mgci_extended, i(cvegeo_text) j(period)

rename cvegeo_text cvegeo

export delimited using "trade_connectivity_maps.csv", replace

restore
