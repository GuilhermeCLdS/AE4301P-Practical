%FindF16Dynamics;

% Longitudenal stuff
SS_long.StateName;
SS_long.InputName;
SS_long.OutputName;

% Lateral stuff
SS_lat.StateName;
SS_lat.InputName;
SS_lat.OutputName;

[t,x] = f16_simulate(trim, linspace(0,5,501));

sim('Controller_template');

%size(sim_outputs.Time)
%size(sim_outputs.Data)

trim.state;
t = sim_outputs.Time;
% No noise
% Longitudenal
    % Elevator to pitch rate
elevator = sim_inputs.Data(:, 2) * pi/180; % rad
pitch_rate = sim_outputs.Data(:, 11); %rad/s

figure
hold on
plot(t, elevator)
plot(t, pitch_rate)
legend('elevator', 'pitch rate')
hold off

    % Elevator to normal load
normal_load = sim_outputs.Data(:, 15); % no unit

%figure
%plot(elevator, normal_load);
figure
hold on
plot(t,elevator)
plot(t,normal_load)
legend('Elevator', 'Normal load')
hold off

    % Thrust to airspeed (including coupling)
thrust = sim_inputs.Data(:, 1); %lbs
airspeed = sim_outputs.Data(:, 7); % ft/s

figure
hold on 
plot(t, thrust)
plot(t, airspeed)
legend('thrust', 'airspeed')
hold off
% Lateral
    % Aileron to roll rate
aileron = sim_inputs.Data(:, 3)* pi/180; % deg
roll_rate = sim_outputs.Data(:, 10); %rad/s

figure
hold on
plot(t,aileron)
plot(t, roll_rate)
legend('aileron', 'roll rate')
hold off

    % Aileron to roll angle
roll_angle = sim_outputs.Data(:, 4); %rad

figure
hold on
plot(t,aileron)
plot(t,roll_angle)
legend('aileron', 'roll angle')
hold off

    % Rudder to yaw rate
rudder = sim_inputs.Data(:, 4)* pi/180; %deg
yaw_rate = sim_outputs.Data(:, 12); % rad/s

figure
hold on
plot(t,rudder)
plot(t,yaw_rate)
legend('rudder', 'yaw rate')
hold off

    % Rudder to sideslip
sideslip = sim_outputs.Data(:, 9); % rad

figure
hold on
plot(t,rudder)
plot(t,sideslip)
legend('rudder', 'sideslip')
hold off

    % Roll angle to heading change
heading = sim_outputs.Data(:, 6); % rad
figure
hold on
plot(t, roll_angle)
plot(t, heading)
legend('roll angle', 'heading')
hold off