setup_f16;
FindF16Dynamics
trim.accepted                       
[trim.residual trim.tolerance]      % residuals vs. allowed tolerances
trim.thrust                         % trim thrust [lbf]
trim.control                        % trim elevator, aileron, rudder [deg]
rad2deg(trim.state(8))              % trim angle of attack [deg]
rad2deg(trim.state(5))              % trim pitch angle [deg]
[t,x] = f16_simulate(trim,linspace(0,5,501));
format shortG
max(abs(x - x(1,:))) 

% addition of step_input_settings so the variables dont get wiped every
% time

step_input_settings;

%3.1 step 3

sim('Controller_template');

figure; plot(sim_outputs.Time, sim_outputs.Data(:,3)); ylabel('h [ft]'); xlabel('t [s]'); grid on
figure; plot(sim_outputs.Time, sim_outputs.Data(:,7)); ylabel('V [ft/s]'); xlabel('t [s]'); grid on
max(abs(sim_outputs.Data(:,3) - sim_outputs.Data(1,3)))   % max altitude deviation [ft]
max(abs(sim_outputs.Data(:,7) - sim_outputs.Data(1,7)))   % max airspeed deviation [ft/s]

SS_long.InputName
SS_long.OutputName
damp(SS_long)

figure; step(SS_long('q','Elevator_cmd'), 10); grid on      % I did 10s, 25s, 300s for every of these
figure; step(SS_long('q','Elevator_cmd'), 300); grid on
figure; step(SS_long('ncg_z','Elevator_cmd'), 10); grid on
zero(SS_long('ncg_z','Elevator_cmd'))

SS_lat.InputName
SS_lat.OutputName
damp(SS_lat)

figure; step(SS_lat('p','Aileron_cmd'), 10); grid on         % I did 10s, 300s for these
figure; step(SS_lat('phi','Aileron_cmd'), 10); grid on
figure; step(SS_lat('r','Rudder_cmd'), 10); grid on
figure; step(SS_lat('beta','Rudder_cmd'), 10); grid on

g = 32.17; V0 = 600;                % [ft/s^2], [ft/s]
[phi_resp, t] = step(SS_lat('phi','Aileron_cmd'), 20);
psi_resp = step(SS_lat('psi','Aileron_cmd'), t);
psidot = gradient(psi_resp, t);
figure; plot(t, psidot, t, g/V0*phi_resp, '--'); grid on
xlabel('t [s]'); ylabel('rad/s'); legend('\psi-dot from model','(g/V)\cdot\phi')