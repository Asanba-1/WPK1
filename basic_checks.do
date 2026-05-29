gl dir="D:/WELLCOME_TRUST/2026"


gl do="$dir/do"
gl raw="$dir/raw/"

use "$raw/climate_kintampo_mortality.dta", clear
des event date dob dod dod1
label list
fre event residence sex


use "$raw/Nav_Climate_Mortality_update_final_june2.dta", clear
des event date dob
label list
fre event residence sex


use "$raw/Dodowa_climate_mortality_New.dta", clear
des event date dob
label list
fre event residence sex
