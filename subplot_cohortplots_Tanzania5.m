%open figures
h1 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTnothing_yalign_NOtrap_2.fig','reuse');
ax1 = gca; pause(2)
h2 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTtoolonly_yalign_NOtrap_2.fig','reuse'); 
ax2 = gca; pause(2)
h3 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTITNonly_yalign_NOtrap_2.fig','reuse'); 
ax3 = gca; pause(2)
h4 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTboth_yalign_NOtrap_2.fig','reuse'); 
ax4 = gca; pause(2)


h = figure; %create new figure
%create and get handle to the subplot axes
s1 = subplot(2,2,1); 
s2 = subplot(2,2,2);
s3 = subplot(2,2,3); 
s4 = subplot(2,2,4);

%get handle to all the children in the figure
fig1 = get(ax1,'children'); 
fig2 = get(ax2,'children');
fig3 = get(ax3,'children'); 
fig4 = get(ax4,'children');

%copy children to new parent axes i.e. the subplot axes
copyobj(fig1,s1, 'legacy'); 
copyobj(fig2,s2, 'legacy');
copyobj(fig3,s3, 'legacy'); 
copyobj(fig4,s4, 'legacy');

%print
set(hh, 'PaperUnit', 'centimeters');
printto=['-d' fileformat];
filenamewithextension=[filename '.' fileformat];
print(hh, printto, filenamewithextension);