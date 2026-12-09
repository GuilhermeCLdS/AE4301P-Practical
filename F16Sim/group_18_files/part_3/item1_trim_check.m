trim = f16_trim(600, 10000, 0, 'level');

[t, x] = f16_simulate(trim, linspace(0, 5, 501));

% N, E, h, phi, theta, psi, V, alpha, beta, p, q, r
names = {'North', 'East', 'Altitude', 'Phi (roll angle)', 'Theta (pitch angle)', 'Psi (heading angle)', 'Velocity', 'Alpha (angle of attack)', 'Beta (sideslip)', 'p (Roll rate)', 'q (pitch rate)', 'r (yaw rate)'}


% Confirming the deviations from trim are within acceptable tolerances.

disp(trim.accepted)
table(trim.residualNames(:), trim.residual(:), trim.tolerance(:), 'VariableNames', {'Residual', 'Value', 'Tolerance'})

for i = 1:12;

    figure
    plot(t, x(:, i) - x(1, i))
    title(names{i})
    xlabel('time [s]')

end

