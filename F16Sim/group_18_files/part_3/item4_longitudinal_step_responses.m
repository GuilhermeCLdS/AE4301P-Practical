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

% the relation between 

% elevator to pitch rate and normal load
if ELEVATOR == true
    figure
    plot(time, sim_outputs.Data(:, 11), 'DisplayName', output_names{11}) % pitch rate q [rad/s]  
    legend
    title('Elevator Step Response')
    xlabel('Time [s]')
    grid on

    figure
    plot(time, sim_outputs.Data(:, 15), 'DisplayName', output_names{15}) % normal load n_cg_z
    legend
    title('Elevator Step Response')
    xlabel('Time [s]')
    grid on
end

%Elevator push -> pitch rate goes negative extremely fast to approx -0.08 rad/s showing short period. It then increases a bit and then decreases
%again exhibiting signs of phugoid before returning back to its trim state
%Normal load: Initially an incredible small increase in normal load before
%significantly decreasing and only increasing again after approximately 35
%s.

%Velocity increases slightly before returning. 

%Altitude decreases below 0 and then increases slightly again showing a
%phugoid motion. 
%The pitch angle is only decreasing



% Thrust to airspeed
if THRUST == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 7), 'DisplayName', output_names{7}) % Velocity V [ft/s]
    hold off
    legend
    title('Thrust Step Response')
    xlabel('Time [s]')
    grid on
end

%Step in thrust -> The velocity increases at a delayed time and reaches its
%maximum only at about 25 seconds. And then decreases again to its original
%part in almost exactly 1 minute
%The pitch angle increases as well and only returns later than 60 s. It
%increases by approximately 0.051, the pitch rate also ocillates but very
%little.
%The load factor increases drastically as well before the velocity
%increases and then decreases significantly but still remains positive.
%This is all in between 0.99-1.01 so very small change. -> but still
%exhibitis a phugoid coupling



% plotting all responses see longitudenal coupling
if PLOT_EVERYTHING == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 7),  'DisplayName', output_names{7})  % Velocity [ft/s]
    plot(time, sim_outputs.Data(:, 3),  'DisplayName', output_names{3})  % Altitude [ft]
    hold off
    legend
    title('Longitudinal responses')
    xlabel('Time [s]')
    grid on

    figure
    hold on
    plot(time, sim_outputs.Data(:, 5),  'DisplayName', output_names{5})  % Pitch angle theta [rad]
    plot(time, sim_outputs.Data(:, 8),  'DisplayName', output_names{8})  % Alpha [rad]
    plot(time, sim_outputs.Data(:, 11), 'DisplayName', output_names{11}) % Pitch rate q [rad/s]
    hold off
    legend
    title('Longitudinal responses')
    xlabel('Time [s]')
    grid on

    figure
    plot(time, sim_outputs.Data(:, 15), 'DisplayName', output_names{15}) % n_cg,z
    legend
    %legend('p-roll rate', 'Phi-roll angle', 'r-yaw rate', 'Beta-sideslip')
    title('Longitudinal responses')
    xlabel('Time [s]')
    grid on
end