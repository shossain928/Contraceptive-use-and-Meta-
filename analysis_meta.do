*gl box "C:\Users\IPA\Dropbox\Shared\Research\Meta-analysis on Mental health -Covid-19\Health workers"
gl box "C:\Users\LAPAID\Dropbox\Shared\Research\Meta-analysis on Mental health -Covid-19\HIV prevalence"
gl fig "C:\Users\LAPAID\Dropbox\Shared\Research\Meta-analysis on Mental health -Covid-19\HIV prevalence\Figures"



import excel "C:\Users\LAPAID\Dropbox\Shared\Research\Meta-analysis on Mental health -Covid-19\HIV prevalence\Meta_data_hiv_f.xlsx", sheet("Combined") firstrow clear
 

replace ResponseRate="" if ResponseRate=="N.A."
gen ResponseRat=real(ResponseRate)

meta set hiv hiv_low	hiv_up, studylabel(author_year) civartol(0.1) 
meta forestplot _id Country _plot _esci _weight, random title("Prevalence of HIV (95% CI)")
meta funnelplot, random title("(a) Funnelplot for HIV")
meta bias, egger random
graph export "$fig\hiv_funnel.tif", as(tif) name("Graph") replace

meta set syphilis	syphilis_low	syphilis_up, studylabel(author_year) civartol(0.1) 
meta forestplot _id Country _plot _esci _weight, random title("Prevalence of Syphilis (95% CI)")
meta funnelplot, random title("(b) Funnelplot for Syphilis")
graph export "$fig\syphilis_funnel.tif", as(tif) name("Graph") replace

			
meta set coinfection	coinfection_low	coinfection_up, studylabel(author_year) civartol(0.1) 
meta forestplot _id Country _plot _esci _weight, random title("Prevalence of Co-infection (95% CI)")
meta funnelplot, random title("(c) Funnelplot for Co-infection")
graph export "$fig\co-infection_funnel.tif", as(tif) name("Graph") replace

