trim = f16_trim(600, 10000, 0, 'level');

[t, x] = f16_simulate(trim, linspace(0, 5, 501));



% N, E, h, phi, theta, psi, V, beta, p, q, r, n_cg,z
names = {'North', 'East', 'Altitude', 'Phi (roll angle)', 'Theta (pitch angle)', 'Psi (heading angle)', 'Velocity', 'Alpha (angle of attack)', 'Beta (sideslip)', 'p (Roll rate)', 'q (pitch rate)', 'r (yaw rate)'}


% Find F16 Dynamics

FindF16Dynamics;


for i = 1:12;

    figure
    plot(t, x(:, i))
    title(names{i})
    xlabel('time [s]')

end

