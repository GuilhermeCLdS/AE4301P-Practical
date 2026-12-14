% Find F16 Dynamics (Linearised)
FindF16Dynamics;

% step input settings (which input to step, and how big)
step_input_settings

% Lateral state space information
SS_lat.StateName;

StateNames = {  'phi', 
                'psi', 
                'Vt', 
                'beta', 
                'p', 
                'r', 
                'thrust_state', 
                'aileron_state', 
                'rudder_state'};

SS_lat.InputName;

InputNames = {  'Thrust_cmd',
                'Aileron_cmd',
                'Rudder_cmd'};

SS_lat.OutputName;

OutputNames = { 'phi',
                'psi',
                'Vt',
                'beta',
                'p',
                'r'};


