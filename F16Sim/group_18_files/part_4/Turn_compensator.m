%Turn factor compensator and longitudinal command handling

omega_washout = 1;

out_VOR = sim('VOR_beacons', 'ReturnWorkspaceOutputs', 'on');
sig_h = out_VOR.logsout.getElement('h_ref').Values
