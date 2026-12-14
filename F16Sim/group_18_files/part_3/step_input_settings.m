addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'unit_conversions'))

% Which step input to give?

THRUST   = false   % not needed for lateral modes
ELEVATOR = true    % not needed for lateral modes
AILERON  = false
RUDDER   = false

PLOT_EVERYTHING = false; % doesn't include linear responses yet

% Simulation properties

sim_time = 60; % sets how long both simulations run for

% error tolerances (linear vs non-linear) [rad]
phi_tolerance  = deg2rad(1);     % D1 roll angle requirement
psi_tolerance  = deg2rad(0.5);   % D3 heading requirement
beta_tolerance = deg2rad(2);     % D2 sideslip test size (chosen scale, not a requirement)

% ========== Inputs [metric] ==========
SI_Thrust               = 0;
SI_delta_elevator       = 0;
SI_delta_aileron        = 0;
SI_delta_rudder         = 0;

% ========== Inputs [Non-SI] ==========

non_si_Thrust_step      = N2lbf(SI_Thrust);
deg_delta_elevator      = rad2deg(SI_delta_elevator);
deg_delta_aileron       = rad2deg(SI_delta_aileron);
deg_delta_rudder        = rad2deg(SI_delta_rudder);


% step response magnitudes:
% they are the same for the linear and non-linear models for fair testing


% thrust:  1 degree
if THRUST == true
    thrust_step_lbf = non_si_Thrust_step;
    thrust_linear_step_response_options = stepDataOptions('Amplitude', thrust_step_lbf, 'Delay', 1); % options for linear system response
else
    thrust_step_lbf = 0;
    thrust_linear_step_response_options = stepDataOptions('Amplitude', thrust_step_lbf, 'Delay', 1); % options for linear system response
end

% elevator:  1 degree
if ELEVATOR == true
    elevator_step_deg = deg_delta_elevator;
    elevator_step_rad = deg2rad(elevator_step_deg);
    elevator_linear_step_response_options = stepDataOptions('Amplitude', elevator_step_deg, 'Delay', 1); % options for linear system response
else
    elevator_step_deg = 0;
    elevator_step_rad = deg2rad(elevator_step_deg);
    elevator_linear_step_response_options = stepDataOptions('Amplitude', elevator_step_deg, 'Delay', 1); % options for linear system response
end

% elevator: 1 degree
if ELEVATOR == true
    elevator_step_deg = 1;
    elevator_step_rad = elevator_step_deg * pi/180;
else
    elevator_step_deg = 0;
    elevator_step_rad = elevator_step_deg * pi/180;
end

% thrust:  1000 Newtons
if THRUST == true
    thrust_step_N = 1000;
    thrust_step_lbf = thrust_step_N * 0.224809;
else
    thrust_step_N = 0;
    thrust_step_lbf = thrust_step_N * 0.224809;
end


% aileron: 1 degree
if AILERON == true
    aileron_step_deg = deg_delta_aileron;
    aileron_step_rad = deg2rad(aileron_step_deg);
    aileron_linear_step_response_options = stepDataOptions('Amplitude', aileron_step_deg, 'Delay', 1); % options for linear system response
else
    aileron_step_deg = 0;
    aileron_step_rad = deg2rad(aileron_step_deg);
    aileron_linear_step_response_options = stepDataOptions('Amplitude', aileron_step_deg, 'Delay', 1); % options for linear system response
end

% rudder:  1 degree
if RUDDER == true
    rudder_step_deg = deg_delta_rudder;
    rudder_step_rad = deg2rad(rudder_step_deg);
    rudder_linear_step_response_options = stepDataOptions('Amplitude', rudder_step_deg, 'Delay', 1); % options for linear system response
else
    rudder_step_deg = 0;
    rudder_step_rad = deg2rad(rudder_step_deg);
    rudder_linear_step_response_options = stepDataOptions('Amplitude', rudder_step_deg, 'Delay', 1); % options for linear system response
end





