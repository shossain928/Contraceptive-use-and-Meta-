
*************** Data Cleaning ************

drop AD AE AF AG AH AI AJ

drop if serialno==. 


********************** Meta analysis (Forest and Funnel Plot) **************
meta set modern mod_li mod_ui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Modern Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Modern Contraceptive Method")
meta bias, egger random

meta set traditional trad_li trad_ui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Traditional Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Traditional Contraceptive Method")
meta bias, egger random


meta set femalesterilization female_sterli female_strui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Female Sterilization Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Female Sterilization Contraceptive Method")
meta bias, egger random


meta set malesterilization male_sterli male_sterui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Male Sterilization Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Male Sterilization Contraceptive Method")
meta bias, egger random


meta set injectables injeli injecui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Injectables Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Injectables Contraceptive Method")
meta bias, egger random

meta set iud iudli iudui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of IUD Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for IUD Contraceptive Method")
meta bias, egger random

meta set pills pillli pillui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Pills Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Pills Contraceptive Method")
meta bias, egger random


meta set condoms condomsli condomui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Condoms Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Condoms Contraceptive Method")
meta bias, egger random

meta set periodicabstinence periodicli periodicui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Periodic Abstinence Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Periodic Abstinence Contraceptive Method")
meta bias, egger random


meta set withdrawl withdrawli withdrawui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Withdrawal Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Withdrawal Contraceptive Method")
meta bias, egger random


meta set implants implantsli implantsui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Implants Contraceptive Methods (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Implants Contraceptive Method")
meta bias, egger random


meta set contraceptiveuses contraceptiveli contraceptiveui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of any Contraceptive Methods uses (95% CI)")
meta funnelplot, random title("(a) Funnelplot for any Contraceptive Method uses")
meta bias, egger random


meta set urban urbanli urbanui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Contraceptive Methods uses in Urban areas (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Contraceptive Methods uses in Urban areas ")
meta bias, egger random


meta set rural ruralli ruralui, studylabel(authorname)
meta forestplot _id _plot _esci _weight, random title("Prevalence of Contraceptive Methods uses in Rural areas (95% CI)")
meta funnelplot, random title("(a) Funnelplot for Contraceptive Methods uses in Rural areas ")
meta bias, egger random

****** Trends of Contracpetive uses including urban and rural areas*******

gen year=0 if studyduration<2005
replace year=1 if studyduration>=2005 & studyduration<=2010
replace year=2 if year==.  

tabstat contraceptiveuses urban rural , by(year) stat(mean)



