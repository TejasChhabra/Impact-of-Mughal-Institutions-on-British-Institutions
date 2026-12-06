 /*--------------------------------------------
File: Ain-i-Akbari Analysis 
Purpose: Working with Ain-i-Akbari Dataset
Users: Tejas, Sanjana 
-----------------------------------------------*/

** Setting up of the Working Directory 
cd "D:\Political and Institutions Economics"

** Opening up a Dataset
import excel "Ain I Akbari Dataset.xlsx", firstrow sheet("Final Dataset") clear 

** Renaming and Relabelling 
rename MahalRegion Mahal 
rename BighasBiswas Bighas_Amount 
la var Bighas_Amount "Bighas Biswas Amount"

rename RevenueD Revenue 
la var Revenue "Revenue Collected"

rename SayurghalD Sayurghal 
la var Sayurghal "Sayurghal Amount (Exemption)"

la var Castes "Caste of Mahal Heads"

la var MinimumZEasofjama "Zamindar Exp as a % of Land Revenue"
rename MinimumZEasofjama Zamindar_Exp_Percent_Land_Rev

rename Jamaarazidamsbighailah Revenue_By_Agri_Land 
rename Jamamapareadamsbighail Revenue_By_Map_Area



** Removing Spaces from Sarkar and Subha 
foreach var in Sarkar Subha {
    replace `var' = trim(`var')
}

*** Encoding Sarkars 
encode Sarkar, gen(sarkar_id)

** Saving this dataset before operating on it further
save "Final_Ain_I_Akbari_Data.dta", replace 


/*

** Graphical Representation of the Zamindar Expenditure 
preserve 

keep if Zamindar_Exp_Percent_Land_Rev < 100 

twoway ///
    (scatter Zamindar_Exp_Percent_Land_Rev sarkar_id if Subha=="Allahbad", ///
        mcolor(navy) msymbol(circle)) ///
    (scatter Zamindar_Exp_Percent_Land_Rev sarkar_id if Subha=="Agra", ///
        mcolor(maroon) msymbol(square)) ///
    (scatter Zamindar_Exp_Percent_Land_Rev sarkar_id if Subha=="Awadh", ///
        mcolor(forest_green) msymbol(triangle)) ///
    (scatter Zamindar_Exp_Percent_Land_Rev sarkar_id if Subha=="Malwa", ///
        mcolor(orange) msymbol(diamond)), ///
        
    title("Zamindar Expenditure as % of Land Revenue by Subha") ///
    xtitle("Sarkar") ///
    ytitle("Zamindar Expenditure (% of Land Revenue)") ///
	
	xlabel(none) ///
    xscale(off) ///
    
    legend(order(1 "Allahbad" 2 "Agra" 3 "Awadh" 4 "Malwa") ///
           position(6) ring(0) cols(2)) ///
    xlabel(, valuelabel angle(45)) ///
    graphregion(color(white))
	
restore */

** Graphical Representation of the Zamindar Expenditure 

preserve 
keep if Zamindar_Exp_Percent_Land_Rev < 100 

graph box Zamindar_Exp_Percent_Land_Rev if Zamindar_Exp_Percent_Land_Rev < 100, ///
    over(Subha) ///
    title("Distribution of Zamindar Expenditure by Subha") ///
    ytitle("Zamindar Expenditure (% of Land Revenue)") ///
    graphregion(color(white))
	
restore 






