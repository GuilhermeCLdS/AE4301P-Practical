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

w_c = [10000, 5, 3, 2, 1, 0.5, 0.3, 0.2, 0.1];

% ==================== magnitude and phase at different w_c: ====================

magnitude_at_dutch_roll = zeros(size(w_c));
phase_at_dutch_roll = zeros(size(w_c));
zeta_at_corner = zeros(size(w_c));

for k = 1:numel(w_c)

    % ========== filter-only numbers, at the fixed Dutch roll frequency

    corner_frequency = w_c(k); % sweeping these corner frequencies

    omega_washout_yaw = w_c(k); % overrides the frequency in the simulink loop for the sweep

    H = tf([1 0], [1 w_c(k)]); % The transfer function of the filter

    [magnitude, phase] = bode(H, dutch_roll_wn(1)); % bode plot of the filter

    magnitude_at_dutch_roll(k) = magnitude; % magnitude at DR frequency
    phase_at_dutch_roll(k) = phase; % phase at DR frequency


    % ========== closed-loop damping with this washout (gain unchanged)

    sweep_closed_loop = linearize(model, loop_with_gain);

    [~, sweep_zeta, sweep_p] = damp(sweep_closed_loop);

    sweep_mask = imag(sweep_p) > 0;

    zeta_at_corner(k) = sweep_zeta(sweep_mask);


end


lateral_loop_properties;


disp('phase, magnitude and damping at the different corner frequencies')
results = table(w_c(:), magnitude_at_dutch_roll(:), phase_at_dutch_roll(:), zeta_at_corner(:), ...
      'VariableNames', {'w_c', 'magnitude', 'phase_deg', 'zeta_DR'})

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




