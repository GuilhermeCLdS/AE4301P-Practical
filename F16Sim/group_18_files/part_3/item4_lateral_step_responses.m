item3_template_step_simulation

% the relation between 

% aileron-to-roll-rate/roll-angle
if AILERON == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 10) - sim_outputs.Data(1, 10), 'DisplayName', output_names{10}) % roll rate p
    plot(time, sim_outputs.Data(:, 4) - sim_outputs.Data(1, 4), 'DisplayName', output_names{4}) % roll angle phi
    plot(time, sim_outputs.Data(:, 6) - sim_outputs.Data(1, 6), 'DisplayName', output_names{6}) % heading angle psi
    


    [roll_rate_linear_response, t_lin]     = step(SS_lat('p', 'Aileron_cmd'), time, aileron_linear_step_response_options); % roll rate p
    plot(time, roll_rate_linear_response, 'DisplayName', 'roll rate p [Linear]')
    
    [roll_angle_linear_response, t_lin]    = step(SS_lat('phi', 'Aileron_cmd'), time, aileron_linear_step_response_options);
    plot(time, roll_angle_linear_response, 'DisplayName', 'roll angle phi [Linear]')

    [heading_angle_linear_response, t_lin] = step(SS_lat('psi', 'Aileron_cmd'), time, aileron_linear_step_response_options);
    plot(time, heading_angle_linear_response, 'DisplayName', 'heading angle psi [Linear]')

    hold off
    legend
    title('Aileron Step Response')
    xlabel('Time [s]')
    grid on
end


% absolute difference plot for aileron:

if AILERON == true 
    figure
    hold on

    p_error   = abs(roll_rate_linear_response - (sim_outputs.Data(:, 10) - sim_outputs.Data(1, 10)));
    phi_error = abs(roll_angle_linear_response - (sim_outputs.Data(:, 4) - sim_outputs.Data(1, 4))) ./ phi_tolerance .* 100;
    psi_error = abs(heading_angle_linear_response - (sim_outputs.Data(:, 6) - sim_outputs.Data(1, 6))) ./ psi_tolerance .* 100;

    plot(time, p_error, 'DisplayName', 'roll rate p error')
    plot(time, phi_error, 'DisplayName', 'roll angle phi error')
    plot(time, psi_error, 'DisplayName', 'heading angle psi error')


    hold off

    legend

    title('Aileron Step Response')

    ylabel('|linear - nonlinear| [% of tolerance]  (p, r: rad/s)')
    xlabel('Time [s]')

    grid on
end

% Observations:

% aileron push -> plane roll LEFT (p < 0), phi go down (left wing down)
% p jump to ~-0.25 rad/s (~14 deg/s) in ~1 s, then stay -> APERIODIC ROLL

% dutch roll: small wiggle in p and beta (~1.9 s period). 
% weak, because aileron makes mostly roll moment, little yaw
% plane tilt -> lift sideways -> turn left (r < 0, psi down)

% aileron HELD -> roll never stop -> bank grow and grow
% phi pass -pi/2 at ~7.5 s -> lift all sideways. more -> lift point DOWN
% no lift up -> lose altitude -> crash at ~29 s (h = 0)

% plane keep rolling -> lift vector go in circle -> heading wiggle
% plane dive -> speed up -> roll rate grow (p ~ V*delta_a), -0.25 -> -0.5 rad/s

% data after ~29 s = garbage


% rudder-to-yaw-rate/sideslip
if RUDDER == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 12) - sim_outputs.Data(1, 12), 'DisplayName', output_names{12}) % yaw rate r
    plot(time, sim_outputs.Data(:, 9) - sim_outputs.Data(1, 9), 'DisplayName', output_names{9}) % sideslip beta
    plot(time, sim_outputs.Data(:, 4) - sim_outputs.Data(1, 4), 'DisplayName', output_names{4}) % roll angle phi
    plot(time, sim_outputs.Data(:, 6) - sim_outputs.Data(1, 6), 'DisplayName', output_names{6}) % heading angle psi
    


    [yaw_rate_linear_response, t_lin]      = step(SS_lat('r', 'Rudder_cmd'), time, rudder_linear_step_response_options); 
    plot(time, yaw_rate_linear_response, 'DisplayName', 'yaw rate r [Linear]')

    [sideslip_linear_response, t_lin]      = step(SS_lat('beta', 'Rudder_cmd'), time, rudder_linear_step_response_options); 
    plot(time, sideslip_linear_response, 'DisplayName', 'sideslip beta [Linear]')

    [roll_angle_linear_response, t_lin]    = step(SS_lat('phi', 'Rudder_cmd'), time, rudder_linear_step_response_options); 
    plot(time, roll_angle_linear_response, 'DisplayName', 'roll angle phi [Linear]')
    
    [heading_angle_linear_response, t_lin] = step(SS_lat('psi', 'Rudder_cmd'), time, rudder_linear_step_response_options); 
    plot(time, heading_angle_linear_response, 'DisplayName', 'heading angle psi [Linear]')
    
    hold off

    legend

    title('Rudder Step Response')

    xlabel('Time [s]')

    grid on
end

% absolute difference plot for rudder:

if RUDDER == true 
    figure
    hold on

    r_error    = abs(yaw_rate_linear_response - (sim_outputs.Data(:, 12) - sim_outputs.Data(1, 12)));
    beta_error = abs(sideslip_linear_response - (sim_outputs.Data(:, 9) - sim_outputs.Data(1, 9))) ./ beta_tolerance .* 100;
    phi_error  = abs(roll_angle_linear_response - (sim_outputs.Data(:, 4) - sim_outputs.Data(1, 4))) ./ phi_tolerance .* 100;
    psi_error  = abs(heading_angle_linear_response - (sim_outputs.Data(:, 6) - sim_outputs.Data(1, 6))) ./ psi_tolerance .* 100;

    plot(time, r_error, 'DisplayName', 'yaw rate r error')
    plot(time, beta_error, 'DisplayName', 'sideslip beta error')
    plot(time, phi_error, 'DisplayName', 'roll angle phi error')
    plot(time, psi_error, 'DisplayName', 'heading angle psi error')


    hold off
    
    legend
    
    title('Rudder Step Response')
    
    ylabel('|linear - nonlinear| [% of tolerance]  (p, r: rad/s)')
    xlabel('Time [s]')
    
    grid on
end

% Observations:

% rudder push -> nose go LEFT (r < 0) -> wind hit from right (beta > 0)
% beta > 0 + yaw left -> plane roll LEFT (phi < 0, left wing down)

% plane tilt -> lift point sideways -> path bend -> heading go LEFT (psi down)
% turn rate ~ g*tan(phi)/V -> more bank = faster turn

% dutch roll: fast wiggle (~2 s period), die after ~8-10 s
% beta: settle ~0.007 rad, stay (rudder push vs weathercock, balance)

% slow part: bank keep growing. phi ~ -0.5 rad (~29 deg) at ~15 s
% bank big -> vertical lift (L*cos(phi)) small -> plane sink
% plane sink -> nose drop -> speed up -> SPIRAL DIVE

% h hit 0 at ~59 s -> CRASH. model has no ground, data after 59 s is garbage
% slow ~80 s wiggle after dutch roll = longitudinal mode excited (nonlinear coupling)


% plotting all responses to tease out lateral and longitudenal coupling
if PLOT_EVERYTHING == true
    figure
    hold on
    plot(time, sim_outputs.Data(:, 10), 'DisplayName', output_names{10}) % step response to rudder
    plot(time, sim_outputs.Data(:, 6), 'DisplayName', output_names{6}) % step response to rudder
    plot(time, sim_outputs.Data(:, 12), 'DisplayName', output_names{12}) % step response to rudder
    plot(time, sim_outputs.Data(:, 9), 'DisplayName', output_names{9}) % step response to rudder
    plot(time, sim_outputs.Data(:, 5), 'DisplayName', output_names{5}) % step response to rudder
    plot(time, sim_outputs.Data(:, 3), 'DisplayName', output_names{3}) % step response to rudder
    hold off
    legend
    %legend('p-roll rate', 'Phi-roll angle', 'r-yaw rate', 'Beta-sideslip')
    title('Rudder Step Response')
    xlabel('Time [s]')
    grid on
end