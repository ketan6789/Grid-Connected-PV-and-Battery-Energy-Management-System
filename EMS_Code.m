function [Grid_Ctrl, Bat_Ch_Ctrl, Bat_Dis_Ctrl] = fcn(Grid_Status, BAT1, BAT2, BAT3, DCH1, DCH2, DCH3)
% # Inputs:
% Grid_Status: 1 (ON), 0 (OFF)
% BATx: 1 (ON), 0 (OFF)
% DCHx: 1 (Charging), 0 (Discharging)
%
% # Outputs (Unified Mapping):
% Grid_Ctrl:    1(120A), 2(60A), 0(OFF)
% Bat_Ch_Ctrl:  1(120A), 2(60A), 3(40A), 4(30A), 5(20A), 0(OFF)
% Bat_Dis_Ctrl: 1(120A), 2(60A), 3(40A), 4(30A), 5(20A), 0(OFF)

%% 1. Initialize & Pre-calculate Counts
Grid_Ctrl = 0;
Bat_Ch_Ctrl = 0;
Bat_Dis_Ctrl = 0;

% num_ch: Batteries that are ON AND in Charging mode (DCH=1)
num_ch = (BAT1==1 && DCH1==1) + (BAT2==1 && DCH2==1) + (BAT3==1 && DCH3==1);

% num_dis: Batteries that are ON AND in Discharging mode (DCH=0)
num_dis = (BAT1==1 && DCH1==0) + (BAT2==1 && DCH2==0) + (BAT3==1 && DCH3==0);

% num_ev_on: Total number of batteries currently switched ON
num_ev_on = (BAT1==1) + (BAT2==1) + (BAT3==1);


%% 2. Logic Selection based on Grid Status

if Grid_Status == 0
    %% --- CASE A: GRID IS OFF (Scratchpad Logic) ---
    Grid_Ctrl = 0; % Force Grid output to 0
    
    % Charging Logic (Grid OFF)
    if num_ch == 1,      Bat_Ch_Ctrl = 1; % 120A
    elseif num_ch == 2,  Bat_Ch_Ctrl = 2; % 60A
    elseif num_ch == 3,  Bat_Ch_Ctrl = 3; % 40A
    end
    
    % Discharging Logic (Grid OFF)
    if num_dis == 1,     Bat_Dis_Ctrl = 1; % 120A
    elseif num_dis == 2, Bat_Dis_Ctrl = 2; % 60A
    elseif num_dis == 3, Bat_Dis_Ctrl = 3; % 40A
    end

else
    %% --- CASE B: GRID IS ON (48kW Balanced Logic) ---
    
    % Grid Control Logic
    % Rule: If even 1 battery is charging, Grid drops to 24kW (Mode 2)
    % Rule: If no batteries charging (OFF or all Discharging), Grid takes 48kW (Mode 1)
    if num_ch > 0
        Grid_Ctrl = 2; % 60A / 24kW
    else
        Grid_Ctrl = 1; % 120A / 48kW
    end
    
    % Charging Logic (Grid ON - 24kW shared)
    if num_ch == 1,      Bat_Ch_Ctrl = 2; % 60A
    elseif num_ch == 2,  Bat_Ch_Ctrl = 4; % 30A
    elseif num_ch == 3,  Bat_Ch_Ctrl = 5; % 20A
    end
    
    % Discharging Logic (Grid ON - 24kW shared)
    if num_dis == 1,     Bat_Dis_Ctrl = 2; % 60A
    elseif num_dis == 2, Bat_Dis_Ctrl = 4; % 30A
    elseif num_dis == 3, Bat_Dis_Ctrl = 5; % 20A
    end
end

end
