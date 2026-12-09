% Which step input to give?

THRUST   = false    % not needed for lateral modes
ELEVATOR = false    % not needed for lateral modes
AILERON  = false
RUDDER   = false

PLOT_EVERYTHING = true

% step responsed magnitudes:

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

