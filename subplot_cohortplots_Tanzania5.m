%open figures
h1 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTnothing_yalign_NOtrap_2.fig','reuse');
ax1 = gca; pause(5)
h2 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTtoolonly_yalign_NOtrap_2.fig','reuse'); 
ax2 = gca; pause(5)
h3 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTITNonly_yalign_NOtrap_2.fig','reuse'); 
ax3 = gca; pause(5)
h4 = openfig('/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/Tanzania5_casesPPA_CMest_MIXrandom_EIRmid_ITN60_comb50CI_COHORTboth_yalign_NOtrap_2.fig','reuse'); 
ax4 = gca; 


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
copyobj(fig1,s3); 
copyobj(fig2,s4);
copyobj(fig3,s1); 
copyobj(fig4,s2);

%for axis
k_incr = 1;


%set axis limits
ylim(s1, [0, 1.8]);
ylim(s2, [0, 1.8]);
ylim(s3, [0, 1.8]);
ylim(s4, [0, 1.8]);

xlim(s1, [1, 5]);
xlim(s2, [1, 5]);
xlim(s3, [1, 5]);
xlim(s4, [1, 5]);

%set x axis labels
xticks(s1, 1 : 1: 5);
xticklabels(s1,{'0%', '20%', '40%', '60%', '80%'});
xticks(s2, 1 : 1: 5);
xticklabels(s2,{'0%', '20%', '40%', '60%', '80%'});
xticks(s3, 1 : 1: 5);
xticklabels(s3,{'0%', '20%', '40%', '60%', '80%'});
xticks(s4, 1 : 1: 5);
xticklabels(s4,{'0%', '20%', '40%', '60%', '80%'});

%axis labels
xlabel(s1,'coverage')
xlabel(s2,'coverage')
xlabel(s3,'coverage')
xlabel(s4,'coverage')

ylabel(s1,'cases ppa')
ylabel(s2,'cases ppa')
ylabel(s3,'cases ppa')
ylabel(s4,'cases ppa')

%titles
title(s1, '(a) ITN')
title(s2, '(b) ITN + new intervention')
title(s3, '(c) none')
title(s4, '(d) new intervention')

%print
%paper settings if saved to pdf
set(h, 'PaperUnit', 'centimeters');
printto=['-d' 'png'];
filenamewithextension='/scicore/home/chitnis/denadr00/EACoMoPP/adrian_article2/scenarios/Tanzania5/plots/cohorts_Tanzania.png';

print(h, printto, filenamewithextension);
