% Imports
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'part_3'))
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'unit_conversions'))

if ~exist('SS_lat', 'var')
      FindF16Dynamics; % get the linear model if it doesnt exist already
end

step_input_settings; % step input settings (which input to step, and how big)

% ========== Basic Stuff: ==========

COMPARE_RESPONSES = true;
POLES_AND_ZEROS = true;

s = tf('s');

% ========== Yaw Damper Loop Constants: ==========

% Washout filter (yaw feedback loop)

omega_washout_yaw = 0.87; %rad/s
washoutTimeConstant = 1/omega_washout_yaw;
H_washout = tf([washoutTimeConstant 0], [washoutTimeConstant 1]);

% Yaw Damper (P)ID

yaw_damper_gain = -14.95; % magnitude TBD unit: deg per rad/s (converts r to rudder command input)

yaw_damper = yaw_damper_gain;

% sideslip controller (P)ID

sideslip_controller_gain = 1;

% Low pass filter (sideslip feedback loop)

lowPassTimeConstant = 0.1;
H_lowpass = tf(1, [lowPassTimeConstant 1]);

% plant:

plant = SS_lat('r', 'Rudder_cmd');




% ========== Initial States for Testing: ==========


x0_lat = zeros(9, 1);

initial_state_name = 'rudder_state'; % see reference list below from SS_lat.StateName
initial_state_magnitude = 2; % mind the units! depends on chosen initial state that is being changed

x0_lat(strcmp(SS_lat.StateName, initial_state_name)) = initial_state_magnitude;



% For reference
% StateNames = {  'phi', 
%     'psi', 
%     'Vt', 
%     'beta', 
%     'p', 
%     'r', 
%     'thrust_state', 
%     'aileron_state', 
%     'rudder_state'};

