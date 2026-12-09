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


% activating the simulink model with chosen step inputs
sim('Controller_template');

disp('sim_inputs')
sim_inputs.DataInfo
disp('sim_outputs')
sim_outputs.DataInfo

input_names = { 'Thrust',
    'Elevator',
    'Aileron',
    'Rudder'};


output_names = {'North [ft]', 
    'East [ft]', 
    'h-altitude [ft]', 
    'Phi-roll angle [rad]',
    'Theta-pitch angle [rad]', 
    'Psi-heading angle [rad]', 
    'Velocity [ft/s]', 
    'Alpha-angle of attack [rad]', 
    'Beta-sideslip [rad]', 
    'p-roll rate [rad/s]', 
    'q-pitch rate [rad/s]', 
    'r-yaw rate [rad/s]',
    'n_cg,x-load factor',
    'n_cg,y-load factor',
    'n_cg,z-load factor',
    'Mach number',
    'Dynamic pressure [lbf/ft^2]',
    'Static pressure [lbf/ft^2]'};

time = sim_outputs.Time;


% plotting all responses to LITERALLY NOTHING
if PLOT_EVERYTHING == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 10), 'DisplayName', output_names{10}) % roll rate p
    plot(time, sim_outputs.Data(:, 6), 'DisplayName', output_names{6}) % heading angle psi
    plot(time, sim_outputs.Data(:, 12), 'DisplayName', output_names{12}) % yaw rate r
    plot(time, sim_outputs.Data(:, 9), 'DisplayName', output_names{9}) % sideslip beta
    %plot(time, sim_outputs.Data(:, 5), 'DisplayName', output_names{5}) % pitch angle
    plot(time, sim_outputs.Data(:, 4), 'DisplayName', output_names{4}) % roll angle phi
    %plot(time, sim_outputs.Data(:, 3), 'DisplayName', output_names{3}) % altitude
    hold off
    hold off
    legend
    
    title('No step inputs')
    xlabel('Time [s]')
    grid on
end