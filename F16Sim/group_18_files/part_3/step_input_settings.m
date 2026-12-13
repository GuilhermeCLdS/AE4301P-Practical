% Which step input to give?

THRUST   = false   % not needed for lateral modes
ELEVATOR = true    % not needed for lateral modes
AILERON  = false
RUDDER   = false

PLOT_EVERYTHING = true

% step responsed magnitudes:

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
    aileron_step_deg = 1;
    aileron_step_rad = aileron_step_deg * pi/180;
else
    aileron_step_deg = 0;
    aileron_step_rad = aileron_step_deg * pi/180;
end

% rudder:  1 degree
if RUDDER == true
    rudder_step_deg = 1;
    rudder_step_rad = rudder_step_deg * pi/180;
else
    rudder_step_deg = 0;
    rudder_step_rad = rudder_step_deg * pi/180;
end

