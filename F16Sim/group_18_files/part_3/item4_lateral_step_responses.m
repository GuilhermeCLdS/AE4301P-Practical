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

% aileron-to-roll-rate/roll-angle
if AILERON == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 10), 'DisplayName', output_names{10}) % roll rate p
    plot(time, sim_outputs.Data(:, 4), 'DisplayName', output_names{4}) % roll angle phi
    plot(time, sim_outputs.Data(:, 6), 'DisplayName', output_names{6}) % heading angle psi

    hold off
    legend
    title('Aileron Step Response')
    xlabel('Time [s]')
    grid on
end

% aileron push -> plane roll LEFT (p < 0), phi go down (left wing down)
% p jump to ~-0.25 rad/s (~14 deg/s) in ~1 s, then stay -> APERIODIC ROLL

% dutch roll: small wiggle in p and beta (~1.9 s period). 
% weak, because aileron makes mostly roll moment, little yaw
% plane tilt -> lift sideways -> turn left (r < 0, psi down)

% aileron HELD -> roll never stop -> bank grow and grow
% phi pass -pi/2 at ~7.5 s -> lift all sideways. more -> lift point DOWN
% no lift up -> lose altitude -> crash at ~29 s (h = 0)

% plane keep rolling -> lift vector go in circle -> heading wiggle
% plane dive -> speed up -> roll rate grow (p ~ V*delta_a), -0.25 -> -0.5 rad/s

% data after ~29 s = garbage 


% rudder-to-yaw-rate/sideslip
if RUDDER == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 12), 'DisplayName', output_names{12}) % yaw rate r
    plot(time, sim_outputs.Data(:, 9), 'DisplayName', output_names{9}) % sideslip beta
    plot(time, sim_outputs.Data(:, 4), 'DisplayName', output_names{4}) % roll angle phi
    plot(time, sim_outputs.Data(:, 6), 'DisplayName', output_names{6}) % heading angle psi

    hold off
    legend
    title('Rudder Step Response')
    xlabel('Time [s]')
    grid on
end

% rudder push -> nose go LEFT (r < 0) -> wind hit from right (beta > 0)
% beta > 0 + yaw left -> plane roll LEFT (phi < 0, left wing down)

% plane tilt -> lift point sideways -> path bend -> heading go LEFT (psi down)
% turn rate ~ g*tan(phi)/V -> more bank = faster turn

% dutch roll: fast wiggle (~2 s period), die after ~8-10 s
% beta: settle ~0.007 rad, stay (rudder push vs weathercock, balance)

% slow part: bank keep growing. phi ~ -0.5 rad (~29 deg) at ~15 s
% bank big -> vertical lift (L*cos(phi)) small -> plane sink
% plane sink -> nose drop -> speed up -> SPIRAL DIVE

% h hit 0 at ~59 s -> CRASH. model has no ground, data after 59 s is garbage
% slow ~80 s wiggle after dutch roll = longitudinal mode excited (nonlinear coupling)


% plotting all responses to tease out lateral and longitudenal coupling
if PLOT_EVERYTHING == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 10), 'DisplayName', output_names{10}) % step response to rudder
    plot(time, sim_outputs.Data(:, 6), 'DisplayName', output_names{6}) % step response to rudder
    plot(time, sim_outputs.Data(:, 12), 'DisplayName', output_names{12}) % step response to rudder
    plot(time, sim_outputs.Data(:, 9), 'DisplayName', output_names{9}) % step response to rudder
    plot(time, sim_outputs.Data(:, 5), 'DisplayName', output_names{5}) % step response to rudder
    plot(time, sim_outputs.Data(:, 3), 'DisplayName', output_names{3}) % step response to rudder
    hold off
    legend
    %legend('p-roll rate', 'Phi-roll angle', 'r-yaw rate', 'Beta-sideslip')
    title('Rudder Step Response')
    xlabel('Time [s]')
    grid on
end