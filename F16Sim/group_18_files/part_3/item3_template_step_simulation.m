item2_linear_lateral_model

% activating the simulink model with chosen step inputs
simulation = sim('Controller_template', 'StopTime', num2str(sim_time));

disp('sim_inputs')
sim_inputs = simulation.sim_inputs;
sim_inputs.DataInfo
disp('sim_outputs')
sim_outputs = simulation.sim_outputs;
sim_outputs.DataInfo

input_names = { 'Thrust',
                'Elevator',
                'Aileron',
                'Rudder'};


output_names = {'North [ft]', 
                'East [ft]', 
                'h-altitude [ft]', 
                'Phi-roll angle [rad]',
                'Theta-pitch angle [rad]', 
                'Psi-heading angle [rad]', 
                'Velocity [ft/s]', 
                'Alpha-angle of attack [rad]', 
                'Beta-sideslip [rad]', 
                'p-roll rate [rad/s]', 
                'q-pitch rate [rad/s]', 
                'r-yaw rate [rad/s]',
                'n_cg,x-load factor',
                'n_cg,y-load factor',
                'n_cg,z-load factor',
                'Mach number',
                'Dynamic pressure [lbf/ft^2]',
                'Static pressure [lbf/ft^2]'};

time = sim_outputs.Time;
