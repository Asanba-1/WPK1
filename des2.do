/// FOR DEMOGRAPHICS ANALYSIS ///
use "$raw/Exlude_15", clear


////// basic statistics before collapse
tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)


collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date site)

////// basic statistics After collapse

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)
*save "$raw/Manu", replace










* Install estout package if you haven't already
*ssc install estout

* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

* Export to Excel (recommended)
esttab using "climate_summary.xlsx", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replace

* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replace

* OR export to LaTeX (for academic papers)
esttab using "climate_summary.tex", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replace booktabs



////////////////// PER SITE ANALYSIS ///////////
use "$raw/Exlude_15", clear

keep if site==1

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)

*save "$raw/Dod_Overall", replace

*bysort date:gen tt=_N if event==1
*bysort date:gen tt1=_N 

/////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==2

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)

save "$raw/Kin_Overall", replace

/////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==3

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)


save "$raw/Nav_Overall", replace








* Table with mean, SD, min, max, N
tabstat var1 var2 var3, statistics(mean sd min max n) columns(statistics)

* Summary by group with formatted table
tabstat var1 var2 var3, by(group_var) statistics(mean sd min max n) columns(statistics)

* More comprehensive summary table
tabstat var1 var2 var3, statistics(n mean sd min p25 p50 p75 max) columns(statistics)




/// FOR DEMOGRAPHICS ANALYSIS ///
use "$raw/Exlude_15", clear

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(mean sd min max n) columns(statistics)



*tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,by(site) statistics(mean sd min max n) columns(statistics)

tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean,statistics(n mean sd min max p25 p50 p75 p95) columns(statistics)



use "$raw/Exlude_15", clear

keep if site==3

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)




























* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)


* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replace
	
	
	
	
	
	
	

	
	
	
////   ALL SITES

use "$raw/Exlude_15", clear



* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)


* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replac
	

////////////////// PER SITE ANALYSIS ///////////

////  DODOWA
use "$raw/Exlude_15", clear

keep if site==1

* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)


* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replac



///////// KINTAMPO

use "$raw/Exlude_15", clear

keep if site==2

* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)


* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replac

///////// NAVRONGO

use "$raw/Exlude_15", clear

keep if site==3
* Create the summary statistics table
estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)


* OR export to Word/RTF
esttab using "climate_summary.rtf", ///
    cells("count mean sd min p25 p50 p75 p95 max") ///
    noobs nonumber nomtitle replac



	
	
	
	////////////////// EXCEL FILE
	
	
********************************************************************************
* CLIMATE SUMMARY STATISTICS - ALL SITES AND BY SITE
* Output: One Excel file with multiple sheets
********************************************************************************

* Install estout if needed
* ssc install estout

////////////////////////////////////////////////////////////////////////////////
// TABLE 1: ALL SITES
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear

estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.xlsx", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber replace ///
    title("Summary Statistics - All Sites") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max") ///
    sheet("All Sites")

////////////////////////////////////////////////////////////////////////////////
// TABLE 2: DODOWA (site==1)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==1

estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.xlsx", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber ///
    title("Summary Statistics - Dodowa") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max") ///
    sheet("Dodowa", modify)

////////////////////////////////////////////////////////////////////////////////
// TABLE 3: KINTAMPO (site==2)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==2

estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.xlsx", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber ///
    title("Summary Statistics - Kintampo") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max") ///
    sheet("Kintampo", modify)

////////////////////////////////////////////////////////////////////////////////
// TABLE 4: NAVRONGO (site==3)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==3

estpost tabstat Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.xlsx", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber ///
    title("Summary Statistics - Navrongo") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max") ///
    sheet("Navrongo", modify)

display as result "Tables exported successfully to: climate_summary_complete.xlsx"
display as result "Sheets: All Sites | Dodowa | Kintampo | Navrongo"
