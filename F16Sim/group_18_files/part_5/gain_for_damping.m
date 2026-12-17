function [needed_gain, mode_damping] = gain_for_damping(model, loop_points, parameter_name, ...
    parameter_values, loop_sign, gain_vector, mode_frequency, damping_target)
% gain_for_damping: smallest gain that gives the mode the damping target, at each corner frequency
%   model             simulink model name
%   loop_points       linio points of the open loop (without gain)
%   parameter_name    variable to sweep, e.g. 'omega_washout_yaw'
%   parameter_values  corner frequencies to try
%   loop_sign         -1 or +1, sign of the gain (root locus uses loop_sign * open loop)
%   gain_vector       vector of gains to try
%   mode_frequency    natural frequency of the mode (rad/s)
%   damping_target    damping requirement
%   needed_gain       first gain that fulfills the damping requirement, NaN if none
%   mode_damping      damping of the mode, rows = corner frequencies, columns = gains

  % saving the original value to put it back at the end
  original_value = evalin('base', parameter_name);

  needed_gain = zeros(size(parameter_values));
  mode_damping = zeros(numel(parameter_values), numel(gain_vector));

  for i = 1:numel(parameter_values)

      % Tries this corner frequency (in the base workspace, where simulink reads it)
      assignin('base', parameter_name, parameter_values(i));

      % Re-linearises the open loop around this corner frequency
      open_loop_sweep = linearize(model, loop_points);

      % Find the poles at each of those gains
      closed_loop_poles = rlocus(loop_sign * open_loop_sweep, gain_vector);

      % using only the imaginary poles in the upper half
      upper_half_imaginary_closed_loop_poles = closed_loop_poles;
      upper_half_imaginary_closed_loop_poles(imag(closed_loop_poles) <= 0) = NaN;

      % Taking the pole closest to the natural frequency of the mode

      % natural frequency of the poles in the top half plane
      natural_frequency_upper_half_plane = abs(upper_half_imaginary_closed_loop_poles);

      % How far each pole is from the mode pole with no damping:
      distance_to_mode = abs(natural_frequency_upper_half_plane - mode_frequency);

      % Choosing the pole closest to the undamped natural frequency of the
      % mode
      [~, row_with_mode] = min(distance_to_mode, [], 1);

      % getting the index for that pole in the closed_loop_poles:
      index = sub2ind(size(closed_loop_poles), row_with_mode, 1:numel(gain_vector));

      % Finding the damping of the pole closes to the natural frequency of
      % the mode
      damping_from_sweep = -real(closed_loop_poles(index)) ./ abs(closed_loop_poles(index));
      mode_damping(i, :) = damping_from_sweep;

      % Saving the first gain that fulfills damping requirement
      first_index = find(damping_from_sweep >= damping_target, 1);

      if isempty(first_index)
          needed_gain(i) = NaN;
      else
          needed_gain(i) = loop_sign * gain_vector(first_index);
      end

  end

  % putting the original value back
  assignin('base', parameter_name, original_value);

end
