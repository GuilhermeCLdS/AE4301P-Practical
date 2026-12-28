% Load factor design
% Find F16 Dynamics (Linearised)

FindF16Dynamics;
SS_long.InputName
SS_long.OutputName
SS_long.StateName

H_pitch_elevator = tf(SS_long(5,2));
H_nz_elevator = tf(SS_long(6,2));

SS_long(5,2)
SS_long(6,2)

% Open loop behaviour
figure
bode(H_pitch_elevator)
grid on
title("Elevator [deg] and Pitch rate q [rad/s] bode")

figure
bode(H_nz_elevator)
grid on
title("Elevator [deg] and load factor ns bode")

figure
rlocus(H_pitch_elevator)
grid on
title("Root locus elevator and pitch rate")

figure
rlocus(H_nz_elevator)
grid on
title("Root locus elevator and load factor")

% Designing the load factor control loop
Kq_pitch_rate_factor = -23; % pitch rate damping gain
Kp_load_factor = -4;       % proportional load-factor gain
Ki_load_factor = -8;       % integrator load factor gain

tau_load_factor = 0.02;    % Low pass filter time

s = tf('s');
H_low_pass = 1/(tau_load_factor*s + 1);
H_nz = Kp_load_factor + Ki_load_factor/s;

% Closed inner loop with pitch rate
closes_sys = feedback(SS_long, Kq_pitch_rate_factor, 2, 5);

% Closed outer loop for n_cg_z
H_closed = feedback(series(H_nz, closes_sys(6,2)), H_low_pass);

figure
bode(H_closed)
grid on
title("CLOSED plot")

figure
rlocus(H_closed)
grid on
title("Closed root locus")

% Section 4.2 checking closed loop with L1
t = (0:0.01:10)';
t_start = 1;
t_end   = 6;
amp     = 0.2;

loadFactorCommand = amp * (t > t_start & t < t_end);
nz_cmd = timeseries(loadFactorCommand, t);

% Run Simulink model (uses nz_cmd and gains already in your workspace)
out = sim('Longitudinal_controller', 'StopTime', '10');

% Pull the logged ncg_z signal
sig = out.logsout.getElement(1).Values;
t_sim = sig.Time;
y_sim = squeeze(sig.Data);

% Compare against nz_cmd
figure
hold on
plot(nz_cmd.Time, nz_cmd.Data, 'LineWidth', 1.5)
plot(t_sim, y_sim, 'LineWidth', 1.5)
hold off
grid on
xlabel('Time [s]')
ylabel('\Delta n_{cg,z}')
legend('nz\_cmd', 'Simulink ncg\_z', 'Location', 'best')

% L1 checks directly on the pulse [1, 6] s
p = (t_sim >= 1) & (t_sim <= 6);
tp = t_sim(p);
yp = y_sim(p);

t10 = tp(find(yp >= 0.02, 1, 'first'));
t90 = tp(find(yp >= 0.18, 1, 'first'));
rise_time = t90 - t10;

peak = max(yp);
overshoot_pct = max(0, (peak - 0.2) / 0.2) * 100;

ss_err = mean(0.2 - y_sim(t_sim >= 5 & t_sim <= 6));

fprintf('Rise time: %.3f s | Peak: %.4f (OS: %.2f%%) | Final-1s err: %.5f\n', ...
    rise_time, peak, overshoot_pct, ss_err);