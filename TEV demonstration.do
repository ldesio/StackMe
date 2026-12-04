
										// ****************************************************
										// DEMONSTRATION DOFILE & TESTBED FOR stackmMe COMMANDS
										//*****************************************************
										
																				// NOTE THAT IF YOU ARE FORCED TO MAKE A "BREAK EXIT" STACKME MAY
																				// TELL YOU THAT STATA DIAGNOSED A PROGRAM ERROR – i.e. YOUR BREAK!
/*																				
I would like to paste a Stata dofile into this window to have you run it through Claude.  
I am using Stata 16.1

>Please paste your .do file text directly into our chat window. I will analyze it using Stata 16.1 syntax rules and constraints.
To help me catch hidden runtime bugs, please also let me know:Any user-written packages you are using (e.g., outreg2, estout, reghdfe).
The structure of your dataset if the script relies on specific variable names or types.
*/

												
use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05.dta", clear

* RAGE RAGESQ RINCOMESQ REDU RMARRIED RINCOME									// Only demographics available for most years


SMsetcontexts rstudyid															// Establish Stata characteristic for data contexts

replace TURNOUT = . if TURNOUT>990												// Set Stata missing data code for TURNOUT
replace TURNOUT = TURNOUT - 1 if YEAR<2005										// TURNOUT is coded 1 & 2 in UK 2005, not 0 and 1

for X in var RLRSP RLRPP1-RLRPP6 RSYM1-RSYM6 RSYML1-RSYML6: replace X=. if X>994
for X in var REDU RAGE RGENDER /*RINCOME1*/ RMARRIED: replace X=. if X>994		// Produce Stata missing data codes for other European Voter data
for X in var RVOTE1 RVOTEP1 PRTEVIDPRT: replace X=. if X>994					// P1 suffix for party voted for; IDPRT for matchng party codes

label var RLRPP1 "Respondent assessed left-right position for party 1"			// Demonstration label for just one variable

rename RINCOME1 RINCOME 														// gendummies needs stubnames to have no numeric suffix
replace RINCOME = . if RINCOME>994

pause off
set trace on
gendummies REDU RGENDER, stubnames(educ sex) includemis || RMARRIED, stubn(wed) includemis // Get  dummies for 3-4 categories each (include missng data as valid)

* or

set trace on
gendummies REDU RGENDER, stubnames(educ sex) includemis || RMARRIED, stubnames(wed)/* aprefix(dummy)*/
																				// (option includemiss recodes missing data to 0 on each dummy)
*rename dudummy* du*	
																				// (produces dummies with no missing data – useful for genii cmd)													
pause off
set trace on
gendi RLRPP1-RLRPP5, selfplace(RLRSP) mis(diff) plugall extradiag prox replace

save "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05a.dta", replace
use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05a.dta", clear
											
gen RAGESQ = RAGE^2
gen RINCOMESQ = RINCOME^2

pause off
set trace on
quietly geniimpute dd_RLRPP1 dd_RLRPP2 dd_RLRPP3 RLRSP, addvars(RAGE RAGESQ RINCOME RINCOMESQ du_educ1 du_educ2 du_educ3 du_sex1 du_sex2 du_wed1 du_wed2 du_wed3) || ///
RSYM1-RSYM4, addvars(RAGE RAGESQ RINCOME RINCOMESQ du_educ1 du_educ2 du_educ3  du_wed1 du_wed2 du_wed3) ||  ///
RSYML1-RSYML4, addvars(RAGE RAGESQ RINCOME RINCOMESQ du_educ1 du_educ2 du_educ3  du_wed1 du_wed2 du_wed3) 


save "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05a.dta", replace
use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05a.dta", clear


pause off
set trace on
genyhats  ii_d_RLRPP1 ii_d_RLRPP2 ii_d_RLRPP3, depv(ii_RLRSP)
																			// (standard Stata syntax)
pause off
set trace on
genyhats ii_d_RLRPP1 ii_d_RLRPP2 ii_d_RLRPP3, depvar(ii_RLRSP) multivariate

pause off
set trace on
genyhats ii@RLRSP: ii_d_RLRPP1 ii_d_RLRPP2 ii_d_RLRPP3 /*, depvar(ii_RLRSP)*/ // Should be bivariate by default
																			// NEEDS TO BE REC
								
/*
When we invoke program `cmd'P (the program doing the heavy lifting for each command) the varlist will either have no or one prefix. That 1 prefix gets 
longer with execution of successive stackMe commands. So what we do on entry to program 'cleanup' (final program before exit to Stata), is add first 
prefix to second prefix (which may be initially empty. Then we add a new first prefix, identifying the command that was just executed, which we rename 
in 'cleanup' to give it the final outcome prefix for that command.
*/


save TEV_UK_64-_05_prestkd.dta, replace											// Save a backup file in case stacking goes wrong..

use TEV_UK_64-_05_prestkd.dta, replace											// Save a backup file in case stacking goes wrong..


pause off
use TEV_UK_64-_05_prestkd.dta, replace

rename RVOTE1 RVOTE
replace RVOTE = . if RVOTE>3 													// Values 5-7 label parties only contesting 2 of 12 elections

set trace on
gendummies RVOTE, includemis													// Need a set of RVOTE dummies for stacking			


pause off
set trace on
genstacks du_RVOTE yb_RSYM yb_id_RLRPP, sl2(stkd party sympathy) sl3(stkd left-right party position) 



pause off
set trace on
genyhats Sd_RVOTE: Sb_RSYM Sbid_RLRPP, limit(3)



*genstacks du_RVOTE1-du_RVOTE3 || yb_RSYM1-yb_RSYM1 || yb_id_RLRPP1-yb_id_RLRPP3




p

use  /Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/STKD_TEV_UK_64-_05.dta"



set trace on											// *********** 		HERE PICK UP THE DATASET THAT DOES NOT INCLUDE 'genyhats' 			*****************
pause off
genstacks du_RVOTE1-du_RVOTE3 || ii_d_RLRPP1-ii_dd_RLRPP3 /*|| i_RSYM1-i_RSYM3 || i_RSYML1-RSYML3*/ // RSYML has no missing data and so no need for imputation
																				// (BUT it's stub overlaps RSYM so treat latter as varlist, `cos shorter)
																				// (shorter stubname means Stata will see longer one as in same battery)
																				// (all vars not mentioned will be copied to the stacked datafile,

																				
set trace on
genstacks im_RSYM imd_RLRPP ybi_RLRPP
																				
														
set trace on
genstacks  ii_d_RLRPP RVOTE /*yb_id_RLRPP */						// (all vars not mentioned will be copied to the stacked datafile,
																				//  constant across observations for each reshaped variable)
																				// No need to list stubs of vars that don't need reshaping
																				// (all unnamed vars will be copied into stacked file, constant
																				//  across stacked battery members)
geniimpute TURNOUT: VOTE Sbid_RLRPP


set trace on
genstacks b_id_RLRPP1-b_id_RLRPP4, item(PRTEVIDPRT) 


set trace on
genstacks b_id_RLRPP, /*selfplace(RLRSP)*/ item(PRTEVIDPRT) /*nodiag*/ /*extra*/		// Comment out test error





use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/STKD_TEV_UK_64-_05.dta", clear



replace RGOVP1 = . if RGOVP1>2
replace RGOVP1 = RGOVP1-1
genplace RLRPP, ind(RGOVP1)


gendist RLRPP, selfplace(RLRSP) mis(diff) limit(3) mprefix(dm2_) pprefix(dp2_) dprefix(dd2_)


qui for Z in num 1/2: replace REUROZ = . if REUROZ>994

genstacks REURO, context(rstudyid) limit(3)

gendist RLRSP: RLRPP, mis(mean) context(rstudyid) round	 aprefix(_rlrsp_)		// 2.5 secs, old; 1.21 sec new

rename d_RLRPP* LRDPARTY*               

replace RVOTE1 = . if RVOTE1>7													// Assign missing data flags

for var RVOTE1 RGENDER RMARRIED REDU RDENOM: replace X = . if X>99

gendummies RGENDER RMARRIED REDU RDENOM COUNTRY, keepmissing

gendummies RGENDER RMARRIED || class_REDU:REDU || class_RDENOM:RDENOM || COUNTRY, extradiag 	// 1 sec old; 

gendummies class_A B: RGENDER RMARRIED || classC: REDU || classD:RDENOM || COUNTRY

replace RVOTE1 = . if RVOTE1>990
replace TURNOUT = . if TURNOUT>990
replace TURNOUT = TURNOUT - 1 if YEAR==2005										// TURNOUT is coded 1 & 2 in 2005, not 0 and 1


geniimpute LRDPARTY1-LRDPARTY4 RVOTE1 RAGE RGENDER: TURNOUT, roundedvalues boundedvalues selected extradiag


geniimpute DENOM1-DENOM4 RREGION RCHURCHA, depvar(VOTE) multivariate context(rstudyid) 


genyhats DENOM1-DENOM4 RREGION RCHURCHA, depvar(VOTE) multivariate context(rstudyid) 


genyhats VOTE: DENOM1-DENOM4 RREGION RCHURCHA, depvar(VOTE) context(rstudyid) 


genyhats DENOM1-DENOM4 RREGION RCHURCHA, depvar(VOTE) context(rstudyid)

genstacks RSYM RSYML LRDPARTY, context(rstudyid) nocheck								// 6m 51s old; 2.5s new

genplace LRDPARTY, context(rstudyid) twostep pprefix(lrp_)

genplace LRDPARTY, context(rstudyid) twostep pprefix(lrp_) call(SMpolarindex )

genmeanstats TURNOUT VOTE, context(rstudyid) stats(mean min max sd)

genmeanstats TURNOUT VOTE, context(rstudyid) stats(mean sd skew kur sweights)

for /*X in*/ new VOTE:  gen X = 0 \ replace X = 1 if STACKID==RVOTE1 \ replace X = . if RVOTE1>994
for var VOTE: gen savX = X \ replace savX = RVOTE1 if RVOTE1>994 \ replace savX = 996 if savX==999 // Code 1 if stack party was voted for; put missing code in sav versn

table RPID4 STACKID if YEAR<2005, c(m VOTE)												// Shows RIPD4 has Lab and Con reversed for EV yearts
for var RPID4: gen temp = X \replace temp = 1 if RPID4==2&YEAR<2005 \replace temp = 2 if RPID4==1&YEAR<2005 \replace RPID4 = temp \drop temp
table RPID4 STACKID if YEAR==2005, c(m VOTE)											// Not for existing British TEV data (which has a different problem)
	
for new PID: gen X = 0 \replace X = RPID2 if STACKID==RPID4 & RPID2<995 				// Set PID to strength of PID if party identified with is not missing
for var PID: gen savX = X 																// PID is zero if missing, according to TEV codebook coding procedure

table RWHICHPM STACKID if YEAR<2005, c(m VOTE)											// Shows RWHICHPM has Lab and Con reversed for EV yearts
for var RWHICHPM: gen temp = X \replace temp = 1 if RWHICHPM==2&YEAR<2005 \replace temp = 2 if RWHICHPM==1&YEAR<2005 \replace RWHICHPM = temp \drop temp
for new THISPM: gen X = 0 \ replace X = 1 if STACKID==RWHICHPM \ replace X = . if RWHICHPM>994 \ gen savX = X \ replace savX = 999 if X==.

for new PCOMP: gen X = 0  \ replace X = 1 if STACKID==RCOMP1a 						 	// Renamed measure of whether stack party/coalitn was best for MIP
for var PCOMP: gen savX = X \ replace savX = RCOMP1a if RCOMP1a>994						// RCOMP1b all missing for Britain

for new CMPSTACK: gen X = 51420 if STACKID==1 \ replace X = 51620 if STACKID==2 \ replace X = 51421 if STACKID==3  ///
      \replace X = 51902 if STACKID==4 \replace X = 51901 if STACKID==5 \replace X = 51110 if STACKID==6 \replace X = 51951 if STACKID==7

				// Following code ensures all demographics scale 0 to 1 and produces a dummy missing data indicator to accompany each, retaining max N in Y-hats
for var RGENDER RMARRIED RREGION RPUBS RSUBCL RINCOME2 ROWNHOUS: gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 // Region 1 is Scotland, yields SNP votes
for var RINCOME1: gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 						  // RINCOME1 retains values 0-3
for var RAGE: replace X = X / 100 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1		  // Produces values 0 - 0.97 (close enough to 1)
for var REDU: replace X = X / 3	\gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1			  // Produces codes 0, 0.667, 1  SHOULD BE CODED 1-3
for var RCHURCHA: replace X = (5-X)/4 if X<5 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 // Proxuces codes 0,1.  NEEDS TO RETAIN BACKWARD CODING
for var REGPCL3: replace X = X / 100 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 	  // Produces codes 0,1
for var RUNION2: replace X = 1 if X==2 \ replace X = 0 if X>2 \gen mX = 0 \replace mX = 1 if X==.	  // Runion2 has no missing data so mRUNION2 is always 0

																									  // Restore original names
*genyhats class_RDENOM1-class_RDENOM4 RREGION RCHURCHA || vote: RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2, depvar(VOTE) context(rstudyid) stackid(STACKID) adjust(no)		
																									  // Failed after 5 contexts (1m 12s); had to abort Stata to recover
genyhats class_RDENOM1-class_RDENOM4 RREGION RCHURCHA, depvar(VOTE) context(rstudyid) /*stackid(STACKID*/) adjust(no) // 30.2 seconds (old); 28.2 new
*genyhats VOTE: RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2, depvar(VOTE) context(rstudyid) stackid(STACKID) yprefix(class)	
																									  // Frailed after first context; aborted Stata
bysort rstudyid STACKID: reg VOTE RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2
predict class_VOTE																					  // By not allowed with predict
																									  
																								


display "Enter variable label (up to 80 chars) _request(macname)

display "`macname'"

*************************************************************************************************************************

scratchpad


local namloc = strrpos("/var/folders/0q/bssdjp717kx6bsyycqlyc26c0000gn/T//
> S_30186.00000q","/") + 1



use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_64-_05.dta", clear
*use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_Archive/TEV_UK_stacked__64-_05.dta", clear

*gen long rstudyid = real(RSTUDYID)

*gen long rrespid = real(RRESPID)

SMsetcontexts rstudyid

drop if STACKID>1	

replace RVOTE1 = . if RVOTE1>990
replace TURNOUT = . if TURNOUT>990
replace TURNOUT = TURNOUT - 1 if YEAR<2005										// TURNOUT is coded 1 & 2 in 2005, not 0 and 1

for X in var RLRSP RLRPP1-RLRPP7 RSYM1-RSYM7 RSYML1-RSYML6 LRDPARTY1-LRDPARTY7: replace X=. if X>994

label var RLRPP1 "Respondent assessed position for party 1"



*set trace on
gendi RLRSP: RLRPP1-RLRPP7 if rstudyid<2720051 [iw=sqrt(OWEIGHT)], contextvars(COUNTRY YEAR) mis(diff) aprefix(dist) xprefix(prox) prox round

/*set tracedepth 32000															// These must be set before the command line is entered
set traceexpand on
set tracesep on
set traceindent off
set tracenumber on
set trace on
*/
*set trace on

genstacks RSYM1-RSYM6 || RSYML1-RSYML6 || RLRPP1-RLRPP6, item(PRTEVIDPRT) 

*drop LRDPARTY1-LRDPARTY7
genstacks RSYM RSYML RLRPP dx_RLRPP , /*selfplace(RLRSP)*/ item(PRTEVIDPRT) extra		// Comment out test error




use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/TEV_UK_Archive/STKD_TEV_UK_64-_05.dta", clear



replace RGOVP1 = . if RGOVP1>2
replace RGOVP1 = RGOVP1-1
genplace RLRPP, ind(RGOVP1)



use "/Users/franklin/Google Drive 2/iDisk/Data & dofiles/TEV from EV +_05 product/TEV_UK_Archive/STKD_TEV_UK_64-_05.dta", clear



gendist RLRPP, selfplace(RLRSP) mis(diff) limit(3) mprefix(dm2_) pprefix(dp2_) dprefix(dd2_)


qui for Z in num 1/2: replace REUROZ = . if REUROZ>994

genstacks REURO, context(rstudyid) limit(3)

gendist RLRSP: RLRPP, mis(mean) context(rstudyid) round	 aprefix(_rlrsp_)		// 2.5 secs, old; 1.21 sec new

rename d_RLRPP* LRDPARTY*               

replace RVOTE1 = . if RVOTE1>7													// Assign missing data flags

for var RVOTE1 RGENDER RMARRIED REDU RDENOM: replace X = . if X>99

gendummies demog_stuba stubb: RGENDER RMARRIED || class_stuba:REDU || COUNTRY, extradiag 	// 1 sec old; 

replace RVOTE1 = . if RVOTE1>990
replace TURNOUT = . if TURNOUT>990
replace TURNOUT = TURNOUT - 1 if YEAR<2005										// TURNOUT is coded 1 & 2 in 2005, not 0 and 1

geniimpute LRDPARTY1-LRDPARTY4 RVOTE1 RAGE RGENDER: TURNOUT/*, roundedvalues boundedvalues selected extradiag*/

genyhats yd_VOTE: DENOM1-DENOM4 RREGION RCHURCHA, depvar(VOTE) context(rstudyid) 

genyhats DENOM1-DENOM4 RREGION RCHURCHA/*,*/ depvar(VOTE) context(rstudyid) ||

genstacks RSYM RSYML LRDPARTY, context(rstudyid) nocheck								// 6m 51s old; 2.5s new
	 
genplace LRDPARTY, context(rstudyid) twostep pprefix(lrp_)

genplace LRDPARTY, context(rstudyid) twostep pprefix(lrp_) call(SMpolarindex )

genmeanstats TURNOUT VOTE, context(rstudyid) stats(mean min max)

genmeanstats TURNOUT VOTE, context(rstudyid) stats(sd skew kur sw)

for /*X in*/ new VOTE:  gen X = 0 \ replace X = 1 if STACKID==RVOTE1 \ replace X = . if RVOTE1>994
for var VOTE: gen savX = X \ replace savX = RVOTE1 if RVOTE1>994 \ replace savX = 996 if savX==999 // Code 1 if stack party was voted for; put missing code in sav versn

table RPID4 STACKID if YEAR<2005, c(m VOTE)												// Shows RIPD4 has Lab and Con reversed for EV yearts
for var RPID4: gen temp = X \replace temp = 1 if RPID4==2&YEAR<2005 \replace temp = 2 if RPID4==1&YEAR<2005 \replace RPID4 = temp \drop temp
table RPID4 STACKID if YEAR==2005, c(m VOTE)											// Not for existing British TEV data (which has a different problem)
	
for new PID: gen X = 0 \replace X = RPID2 if STACKID==RPID4 & RPID2<995 				// Set PID to strength of PID if party identified with is not missing
for var PID: gen savX = X 																// PID is zero if missing, according to TEV codebook coding procedure

table RWHICHPM STACKID if YEAR<2005, c(m VOTE)											// Shows RWHICHPM has Lab and Con reversed for EV yearts
for var RWHICHPM: gen temp = X \replace temp = 1 if RWHICHPM==2&YEAR<2005 \replace temp = 2 if RWHICHPM==1&YEAR<2005 \replace RWHICHPM = temp \drop temp
for new THISPM: gen X = 0 \ replace X = 1 if STACKID==RWHICHPM \ replace X = . if RWHICHPM>994 \ gen savX = X \ replace savX = 999 if X==.

for new PCOMP: gen X = 0  \ replace X = 1 if STACKID==RCOMP1a 						 	// Renamed measure of whether stack party/coalitn was best for MIP
for var PCOMP: gen savX = X \ replace savX = RCOMP1a if RCOMP1a>994						// RCOMP1b all missing for Britain

for new CMPSTACK: gen X = 51420 if STACKID==1 \ replace X = 51620 if STACKID==2 \ replace X = 51421 if STACKID==3  ///
      \replace X = 51902 if STACKID==4 \replace X = 51901 if STACKID==5 \replace X = 51110 if STACKID==6 \replace X = 51951 if STACKID==7

				// Following code ensures all demographics scale 0 to 1 and produces a dummy missing data indicator to accompany each, retaining max N in Y-hats
for var RGENDER RMARRIED RREGION RPUBS RSUBCL RINCOME2 ROWNHOUS: gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 // Region 1 is Scotland, yields SNP votes
for var RINCOME1: gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 						  // RINCOME1 retains values 0-3
for var RAGE: replace X = X / 100 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1		  // Produces values 0 - 0.97 (close enough to 1)
for var REDU: replace X = X / 3	\gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1			  // Produces codes 0, 0.667, 1  SHOULD BE CODED 1-3
for var RCHURCHA: replace X = (5-X)/4 if X<5 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 // Proxuces codes 0,1.  NEEDS TO RETAIN BACKWARD CODING
for var REGPCL3: replace X = X / 100 \gen mX = 0 \replace mX = 1 if X==. \replace X = 0 if mX==1 	  // Produces codes 0,1
for var RUNION2: replace X = 1 if X==2 \ replace X = 0 if X>2 \gen mX = 0 \replace mX = 1 if X==.	  // Runion2 has no missing data so mRUNION2 is always 0

																									  // Restore original names
*genyhats class_RDENOM1-class_RDENOM4 RREGION RCHURCHA || vote: RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2, depvar(VOTE) context(rstudyid) stackid(STACKID) adjust(no)		
																									  // Failed after 5 contexts (1m 12s); had to abort Stata to recover
genyhats class_RDENOM1-class_RDENOM4 RREGION RCHURCHA, depvar(VOTE) context(rstudyid) /*stackid(STACKID*/) adjust(no) // 30.2 seconds (old); 28.2 new
*genyhats VOTE: RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2, depvar(VOTE) context(rstudyid) stackid(STACKID) yprefix(class)	
																									  // Frailed after first context; aborted Stata
bysort rstudyid STACKID: reg VOTE RSUBCL mRSUBCL ROWNHOUS mROWNHOUS RINCOME1 mRINCOME1 REGPCL3 mREGPCL3 RUNION2 mRUNION2
predict class_VOTE																					  // By not allowed with predict
																									  
																								


display "Enter variable label (up to 80 chars) _request(macname)

display "`macname'"

*************************************************************************************************************************

scratchpad

scalar TEST = "test" + " test2"
display TEST


