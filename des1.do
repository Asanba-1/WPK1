********************************************************************************
* CLIMATE SUMMARY STATISTICS - ALL SITES AND BY SITE
* Output: One RTF file with all tables
********************************************************************************

* Install estout if needed
* ssc install estout


local climate_vars Tmax Tmin Tmean RR RR_max RR_min RH RH_max RH_min UTCI UTCI_max UTCI_min HDmean HDmax HD_min HImean HImax HI_min


////////////////////////////////////////////////////////////////////////////////
// TABLE 1: ALL SITES
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear

estpost tabstat `climate_vars', ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.rtf", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber replace ///
    title("Table 1: Summary Statistics - All Sites") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max")

////////////////////////////////////////////////////////////////////////////////
// TABLE 2: DODOWA (site==1)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==1

estpost tabstat `climate_vars', ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.rtf", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber append ///
    title("Table 2: Summary Statistics - Dodowa") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max")

////////////////////////////////////////////////////////////////////////////////
// TABLE 3: KINTAMPO (site==2)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==2

estpost tabstat `climate_vars', ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.rtf", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber append ///
    title("Table 3: Summary Statistics - Kintampo") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max")

////////////////////////////////////////////////////////////////////////////////
// TABLE 4: NAVRONGO (site==3)
////////////////////////////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==3

estpost tabstat `climate_vars', ///
    statistics(count mean sd min p25 p50 p75 p95 max) columns(statistics)

esttab using "climate_summary_complete.rtf", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) p25(fmt(2)) p50(fmt(2)) p75(fmt(2)) p95(fmt(2)) max(fmt(2))") ///
    noobs nonumber append ///
    title("Table 4: Summary Statistics - Navrongo") ///
    collabels("N" "Mean" "SD" "Min" "25th Pct" "Median" "75th Pct" "95th Pct" "Max")

display as result "All tables exported successfully to: climate_summary_complete.rtf"
display as result "Tables included: All Sites | Dodowa | Kintampo | Navrongo"