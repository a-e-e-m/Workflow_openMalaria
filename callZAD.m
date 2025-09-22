function callZAD(matlab_OM_boxplot_parameters, D_boxplot_version)
% callZAD  Run pipeline with a chosen D_boxplot* script and a chosen parameter file.

arguments
    matlab_OM_boxplot_parameters (1,1) string
    D_boxplot_version            (1,1) string
end

% check script exists
runnerPath = string(fullfile('.', D_boxplot_version));

% --- run your pipeline scripts in this workspace ---
filepath=string(fullfile('.', matlab_OM_boxplot_parameters));
Z_load_parameters;     % reads matlab_OM_boxplot_parameters variable
A_load_scenarios;      % builds indices/tables

% run the chosen D_boxplot* SCRIPT in this workspace
run(runnerPath);
end
