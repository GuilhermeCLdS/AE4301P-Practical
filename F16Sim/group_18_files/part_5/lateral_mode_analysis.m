addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'unit_conversions'))
addpath(fullfile(fileparts(mfilename('fullpath')), '..', 'part_3'))

SS_lat


% 1) Analyse pole/zero plot and compare to requirements







% ============================== Requirements ==============================
% D1: Require absolute roll-angle error at most 1 degree within 3 s, remaining inside that 
% band thereafter. D1 adapts MIL-F-9490D, Section 3.1.2.1, Class IV attitude hold.

% D2: zeta_(dutch-roll) >= 0.30
% D3: ...