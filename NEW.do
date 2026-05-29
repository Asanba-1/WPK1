gl dir "D:/WELLCOME_TRUST/2026"
gl raw "$dir/raw"
gl tmp "$dir/tmp"

cap mkdir "$tmp"

use "$raw/climate_kintampo_mortality.dta", clear

drop age
*-----------------------------
* Site ID
*-----------------------------

label drop site
drop site
gen site = 2
label define site 1 "Dodowa" 2 "Kintampo" 3 "Navrongo"
label values site site


*-----------------------------
* EVENT: 1 = Died
*-----------------------------
recode event (1=1) (0=0) (2=0), gen(event_died)
drop event
rename event_died event
label drop event
*label define event 0 "Alive" 1 "Died"
*label values event event

*-----------------------------
* DATE: %tc → %td
*-----------------------------
gen date_d = dofc(date)
format date_d %td
drop date
rename date_d date

*-----------------------------
* DOB: string → %td
*-----------------------------
gen dob_d = date(dob,"DMY")
format dob_d %td
drop dob
rename dob_d dob

*-----------------------------
* DOD: string → %td
*-----------------------------
gen dod_d = date(dod,"DMY")
format dod_d %td
drop dod
rename dod_d dod

save "$tmp/kintampo_clean_Jan_2026.dta", replace

///////// NAVRONGO DATA

use "$raw/Nav_Climate_Mortality_update_final_june2.dta", clear


drop site
gen site = 3
label values site site

* EVENT: 0 = Died → 1 = Died
recode event (0=1) (.=0), gen(event_died)

drop event
rename event_died event
label drop event
*label values event event



* DATE
gen date_d = dofc(date)
format date_d %td
drop date
rename date_d date

* DOB already %tc → %td
gen dob_d = dofc(dob)
format dob_d %td
drop dob
rename dob_d dob

* DOD not available
gen dod = .

save "$tmp/navrongo_clean_Jan_2026.dta", replace

////////// DODOWA

use "$raw/Dodowa_climate_mortality_New.dta", clear
drop site
gen site = 1
label values site site

* EVENT
recode event (0=1) (.=0), gen(event_died)
drop event
rename event_died event
label drop event
*label values event event

* DATE
gen date_d = dofc(date)
format date_d %td
drop date
rename date_d date

* DOB
gen dob_d = dofc(dob)
format dob_d %td
drop dob
rename dob_d dob


gen dod = .

save "$tmp/dodowa_clean_Jan_2026.dta", replace


use "$tmp/kintampo_clean_Jan_2026.dta", clear
append using "$tmp/navrongo_clean_Jan_2026.dta",force
append using "$tmp/dodowa_clean_Jan_2026.dta",force


gen age=(date-dob)/365.25

recode age (0/0.9999=0 "<1yr") (1/4.9999=1 "1-5yr") (5/19.9999=2 "5-20yr") /// 
(20/59.9999=3 "20-60yr")(60/max=4 "60+yr"),gen(agegrp1)

recode age (0/4.9999=0 "Under 5yrs") (5/19.9999=1 "5-20yr") /// 
(20/59.9999=2 "20-60yr")(60/max=3 "60+yr"),gen(Agegrp)


save "$raw/ALLDSS_Death_Climate", replace

*recode site .=1




///////////////// DROPPING 15TH OF EVERY MONTH /////////////////
///////////////////////////////////////////////////////////////////////////////
use "$raw/ALLDSS_Death_Climate", clear


//////////// RENAMING TO MATCHED ALREADY NAMES USED

* Rename Temperature (t2m) variables
rename (t2m_min t2m_max t2m_mean) (Tmin Tmax Tmean)

* Rename d2m variables to RR (Rainfall/Precipitation)
rename (d2m_min d2m_max d2m_mean) (RR_min RR_max RR)       
//// NOTE RR SHOULD BE THE THE RR_mean
* Note: If you want a single RR variable, clarify which d2m variable it maps to.
* If you meant d2m_mean -> RR: rename d2m_mean RR

* Rename Relative Humidity (RH) variables
rename (RH_min RH_max RH_mean) (RH_min RH_max RH)

* Rename Universal Thermal Climate Index (UTCI) variables
rename (UTCI_min UTCI_max UTCI_mean) (UTCI_min UTCI_max UTCI)

* Rename Heat Deficit (HD) variables
rename (HD_max HD_mean) (HDmax HDmean)

* Rename Heat Index (HI) variables
rename (HI_max HI_mean) (HImax HImean)



/// A total of 20,183 (32.79) out of 61,551  was dropped from analysis
gen day_of_month = day(date)  
drop if day_of_month == 15             
drop day_of_month       

save "$raw/Exlude_15", replace

/// FOR DEMOGRAPHICS ANALYSIS ///
use "$raw/Exlude_15", clear
collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date site)
save "$raw/Manu", replace




////////////////// PER SITE ANALYSIS ///////////
use "$raw/Exlude_15", clear

keep if site==1

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)

save "$raw/Dod_Overall", replace

bysort date:gen tt=_N if event==1
bysort date:gen tt1=_N 
/////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==2

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)

save "$raw/Kin_Overall", replace

/////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==3

collapse (sum) event (mean) Tmin Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date)


save "$raw/Nav_Overall", replace

//// COMBINDING ALL THREE SITE //////

use "$raw/Dod_Overall", clear
gen site=1
append using "$raw/Kin_Overall"
replace site=2 if site==.
append using "$raw/Nav_Overall"
replace site=3 if site==.
 

*use "$raw/ALLDSS_Death_Climate", clear


gen yr=year(date)
drop if yr==2003
drop yr
save "$raw/Overall", replace


///// DESCRIPTIVE ANALYSIS DATA ////////
use "$raw/Exlude_15", clear
keep if event==1
save "$raw/Des", replace


///////////////// COMBINDING ALL SITES FOR CASSCROSS OVER /////////////////

///// SITE /////

/*
use "$raw/Dodowa.dta", clear
gen site=1
append using "$raw/Kintampo.dta"
replace site=2 if site==.                     ///// PLEASE WHERE FROM THESE DATA AND WHY ARE WE MERGING THEM AS OVERALL
append using "$raw/Navrongo.dta"
replace site=3 if site==.

save "$raw/OverallCC.dta", replace
*/

////// SEX SPECIFIC ANALYSIS ////
///// By sex ////
use "$raw/Exlude_15", clear

keep if site==1
lab drop sex

//// Since the data set was merge on date, there will be one date with sex //value. Generate a variable to replace the sex value with the same sex // //value for the same date. This comes about for example, a data from //Kintampo on 12thfeb2004 had an event for male, since this dataset is // //recorded for each hour,the sex=1 will be recoded on only one row of // /// 12feb2004 you will need to set the sex=1 for all the dates=12feb2004
// otherwise your collapse will have duoble row, one for sex=1 and another //for missing sex

* Generate a new variable with the non-missing sex per date
egen sex_filled = mode(sex), by(date)

* Replace missing sex with the filled value
replace sex = sex_filled if missing(sex)

* Clean up
drop sex_filled

*recode sex .=2 //This is to help create the casscrossover design, so we don't miss the dates for the controls. leaving it missing will drop them during the collapse stage
recode sex .= 2

collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date sex)

save "$raw/Dod_Sex", replace

/////////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==2

lab drop sex

* Generate a new variable with the non-missing sex per date
egen sex_filled = mode(sex), by(date)

* Replace missing sex with the filled value
replace sex = sex_filled if missing(sex)

* Clean up
drop sex_filled

recode sex .=2

collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date sex)

save "$raw/Kin_Sex", replace

//////////////////////////////////////////////////////////

use "$raw/Exlude_15", clear

keep if site==3

lab drop sex

* Generate a new variable with the non-missing sex per date
egen sex_filled = mode(sex), by(date)

* Replace missing sex with the filled value
replace sex = sex_filled if missing(sex)

* Clean up
drop sex_filled

recode sex .=2

collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date sex)

save "$raw/Nav_Sex", replace

//////////////// COMBINDING ALL SITES SEX FOR CASSCROSS OVER /////////////////

///// MALE /////

use "$raw/Dod_Male.dta", clear
gen sex=0
append using "$raw/Kin_Male.dta"
recode sex .=0
append using "$raw/Nav_Male.dta"
recode sex .=0
save "$raw/Overal_Male.dta", replace


use "$raw/Kin_Female.dta", clear
gen sex=1
append using "$raw/Dod_Female.dta"
recode sex .=1
append using "$raw/Nav_Female.dta"
recode sex .=1
save "$raw/Overal_Female.dta", replace

use "$raw/Overal_Male.dta", clear
append using "$raw/Overal_Female.dta"

save "$raw/Overall_Sex.dta", replace


//////////////////////// AGEGROUP /////////////////////
use "$raw/Exlude_15", clear
keep if site==1

lab drop Agegrp

* Generate a new variable with the non-missing Age per date
egen age_filled = mode(Agegrp), by(date)

* Replace missing Age with the filled value
replace Agegrp = age_filled if missing(Agegrp)

* Clean up
drop age_filled

recode Agegrp .=4


collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date Agegrp)

save "$raw/Dod_Age", replace

/////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==2

lab drop Agegrp

* Generate a new variable with the non-missing Age per date
egen age_filled = mode(Agegrp), by(date)

* Replace missing Age with the filled value
replace Agegrp = age_filled if missing(Agegrp)

* Clean up
drop age_filled

recode Agegrp .=4


collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date Agegrp)

save "$raw/Kin_Age", replace

/////////////////////////////////////////////////////////
use "$raw/Exlude_15", clear
keep if site==3

lab drop Agegrp

* Generate a new variable with the non-missing Age per date
egen age_filled = mode(Agegrp), by(date)

* Replace missing Age with the filled value
replace Agegrp = age_filled if missing(Agegrp)

* Clean up
drop age_filled

recode Agegrp .=4


collapse (sum) event (mean) Tmax Tmean RR RH UTCI HDmax HDmean HImax HImean, by(date Agegrp)

save "$raw/Nav_Age", replace

//////// COMBINING AGEGROUP CASSROSS OVER /////////
use "$raw/Dod_Under5.dta", clear
gen age=0
append using "$raw/Kin_Under5.dta"
replace age=0 if age==.
append using "$raw/Nav_Under5.dta"
replace age=0 if age==.

save "$raw/ALL_Under5", replace 
 
use "$raw/Dod_60Ab.dta", clear
gen age=3
append using "$raw/Kin_60Ab.dta"
replace age=3 if age==.
append using "$raw/Nav_60Ab.dta"
replace age=3 if age==. 
save "$raw/ALL_Aged", replace 

///////////////// COMBINDING ALL SITES FOR CASSCROSS OVER HYBRID DLMN/////////////////

use "$raw/Dodowa1.dta", clear
gen site=1
append using "$raw/Kintampo1.dta"
replace site=2 if site==.
append using "$raw/Navrongo1.dta"
replace site=3 if site==.

save "$raw/OvDLMN.dta", replace

use "$raw/OvDLMN.dta", clear


//////// COMBINDING OF SEX OR CASSCROSS OVER HYBRID DLMN//////////
use "$raw/Dod_Male.dta", clear
gen sex=0
gen site=1
append using "$raw/Kin_Male.dta"
replace sex=0 if sex==.
replace site=2 if site==.
append using "$raw/Nav_Male.dta"
replace sex=0 if sex==.
replace site=3 if site==.

save "$raw/Male.dta", replace

use "$raw/Dod_Female.dta", clear
gen sex=1
gen site=1
append using "$raw/Kin_Female.dta"
replace sex=1 if sex==.
replace site=2 if site==.
append using "$raw/Nav_Female.dta"
replace sex=1 if sex==.
replace site=3 if site==.

save "$raw/Female.dta", replace


//////// COMBINDING OF AGE GROUP OR CASSCROSS OVER HYBRID DLMN//////////
use "$raw/Dod_Under5.dta", clear
gen age=0
gen site=1
append using "$raw/Kin_Under5.dta"
replace age=0 if age==.
replace site=2 if site==.
append using "$raw/Nav_Under5.dta"
replace age=0 if age==.
replace site=3 if site==.

save "$raw/Under5.dta", replace


use "$raw/Dod_five.dta", clear
gen age=1
gen site=1
append using "$raw/Kin_five.dta"
replace age=1 if age==.
replace site=2 if site==.
append using "$raw/Nav_five.dta"
replace age=1 if age==.
replace site=3 if site==.

save "$raw/five.dta", replace

use "$raw/Dod_twenty.dta", clear
gen age=2
gen site=1
append using "$raw/Kin_twenty.dta"
replace age=2 if age==.
replace site=2 if site==.
append using "$raw/Nav_twenty.dta"
replace age=2 if age==.
replace site=3 if site==.

save "$raw/twenty.dta", replace


use "$raw/Dod_60Ab.dta", clear
gen age=3
gen site=1
append using "$raw/Kin_60Ab.dta"
replace age=3 if age==.
replace site=2 if site==.
append using "$raw/Nav_60Ab.dta"
replace age=3 if age==.
replace site=3 if site==.
save "$raw/Above60.dta", replace

*/
///// COMBINDING ALL SES OF CASSCROSSOVER FOR HYBRID DLNM////
use "$raw/Dod_ses1.dta", clear
gen site=1
gen SES=1
appen using "$raw/Kin_ses1.dta"
replace site=2 if site==.
replace SES=1 if SES==.
appen using "$raw/Nav_ses1.dta"
replace site=3 if site==.
replace SES=1 if SES==.

save "$raw/SES1.dta", replace

//// Medium 
use "$raw/Dod_ses2.dta", clear
gen site=1
gen SES=2
appen using "$raw/Kin_ses2.dta"
replace site=2 if site==.
replace SES=2 if SES==.
appen using "$raw/Nav_ses2.dta"
replace site=3 if site==.
replace SES=2 if SES==.

save "$raw/SES2.dta", replace

//// High 
use "$raw/Dod_ses3.dta", clear
gen site=1
gen SES=3
appen using "$raw/Kin_ses3.dta"
replace site=2 if site==.
replace SES=3 if SES==.
appen using "$raw/Nav_ses2.dta"
replace site=3 if site==.
replace SES=3 if SES==.

save "$raw/SES3.dta", replace


