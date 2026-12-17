% imports

lateral_loop_properties;

model = 'yaw_damper_diagram';

% Open loop without gain (for root locus)

loop_no_gain = linio([model '/Yaw Damper'], 1, 'openinput');
loop_no_gain(2) = linio([model '/Washout Filter'], 1, 'output');
open_loop = linearize(model, loop_no_gain);

figure
rlocus(-open_loop)
grid on
title('Root locus Plot of the open loop')

% Closed loop with the gain (for pzmap)

loop_with_gain = linio([model '/r ref'], 1, 'input');
loop_with_gain(2) = linio([model '/Demux'], 2, 'output');
closed_loop = linearize(model, loop_with_gain);

damp(closed_loop)

figure
pzmap(closed_loop)
grid on
title('Closed-Loop Pole-Zero Map')


% Tuning the washout filter:

washout = tf([washoutTimeConstant 0], [washoutTimeConstant 1]);

[wn, zeta, p] = damp(closed_loop);

mask = imag(p) ~= 0;

dutch_roll_p = p(mask);
dutch_roll_wn = wn(mask);
dutch_roll_zeta = zeta(mask);

% dutch_roll_p(1)
% dutch_roll_wn(1)
% dutch_roll_zeta(1)

% Checking different corner frequencies

w_c = logspace(-1, log10(20), 50);



% ==================== magnitude and phase at different w_c: ====================

magnitude_at_dutch_roll = zeros(size(w_c));
phase_at_dutch_roll = zeros(size(w_c));



loop_no_gain_sweep = linio([model '/Yaw Damper'], 1, 'openinput');
loop_no_gain_sweep(2) = linio([model '/Washout Filter'], 1, 'output');

% Vector of gains to try
gain_sweep_vector = linspace(1, 100, 10000);

% natural frequency of the dutch roll

wn_mode = 3.3; %rad/s

% needed gains

[needed_gain, damping_from_sweep] = gain_for_damping(model, loop_no_gain_sweep, ...
    'omega_washout_yaw', w_c, -1, gain_sweep_vector, wn_mode, 0.30);



for k = 1:numel(w_c)

    % ========== filter-only numbers, at the fixed Dutch roll frequency

    H = tf([1 0], [1 w_c(k)]); % The transfer function of the filter

    [magnitude, phase] = bode(H, dutch_roll_wn(1)); % bode plot of the filter

    magnitude_at_dutch_roll(k) = magnitude; % magnitude at DR frequency
    phase_at_dutch_roll(k) = phase; % phase at DR frequency

end


lateral_loop_properties;


disp('phase, magnitude and needed gain at the different corner frequencies')
results = table(w_c(:), magnitude_at_dutch_roll(:), phase_at_dutch_roll(:), needed_gain(:), ...
      'VariableNames', {'w_c', 'magnitude', 'phase_deg', 'needed_gain'})

% ================================================================================


% Bode plot
figure

h = bodeplot(washout);
bode_axes = getaxes(h);
xline(bode_axes(1), dutch_roll_wn(1), '--', 'Dutch Roll');
xline(bode_axes(2), dutch_roll_wn(1), '--');

xline(bode_axes(1), omega_washout_yaw, '--', 'Corner Frequency');
xline(bode_axes(2), omega_washout_yaw, '--');

grid on

% plot of gains and washout corner frequency
figure
semilogx(w_c, abs(needed_gain), 'o-')
grid on
xlabel('\omega_c (rad/s)')
ylabel('|needed gain| for \zeta_{DR} = 0.30')
title('Yaw damper gain needed vs washout corner frequency')
