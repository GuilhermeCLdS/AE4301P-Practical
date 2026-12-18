%Load factor design
% Find F16 Dynamics (Linearised)

FindF16Dynamics;
SS_long.InputName
SS_long.OutputName
SS_long.StateName

H_pitch_elevator = tf(SS_long(5,2));
H_nz_elevator = tf(SS_long(6,2));

SS_long(5,2)
SS_long(6,2)
%Open loop behaviour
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


%Desigining the load factor control loop
%As in the lectures slides mention to add pitch rate feedbac path to damp
%short period oscillations. 

%Testing different gains:
Kq_pitch_rate_factor = -23; %pitch rate damping gain
Kp_load_factor = -4; %proportional load-factor gain
Ki_load_factor = -8; %integrator load factor gain 


tau_load_factor = 0.02; %Low pass filter time

s = tf('s');
H_low_pass = 1/(tau_load_factor*s+1);
H_nz = Kp_load_factor + Ki_load_factor/s;

%closed inner loop with pitch rate
closes_sys = feedback(SS_long, Kq_pitch_rate_factor,2,5);

%Closer out loop for n_cg_z
H_closed = feedback(series(H_nz, closes_sys(6,2)), H_low_pass);

figure
bode(H_closed)
grid on
title("CLOSED plot")

figure
rlocus(H_closed)
grid on
title("Closed root locus")

%Section 4.2 checking closed loop with L1

%Apply +0.2 increment to normal load command of controller check
%10-90%Rise time --> 1 seconds
%overshoot --> 10% of increment
%Tracking error during final second --> 0.01 load factor units

t = (0:0.01:10)';
loadFactorCommand = 0.2 * (t > 1 & t < 6);
nz_cmd = timeseries(loadFactorCommand, t);
loadFactorResponse = lsim(H_closed, loadFactorCommand, t);

figure
hold on
plot(t,loadFactorCommand)
plot(t, loadFactorResponse)
hold off
xlabel('time[s]')
ylabel('Delta n_cg_z')
legend('Load factor command', 'load factor response')
title("Load factor pulse check for n_cg_z")