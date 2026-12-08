% Trade Study 1: Overnight Sensor Duty Cycle vs. Battery Life
C_mah = 80;          % Battery capacity (mAh)
eta = 0.85;          % Usable capacity factor
f_night = 8 / 24;    % 8-hour overnight window
f_day = 16 / 24;     % 16-hour daytime window

I_sense = 4.50;      % Active sensing + MCU pre-filter current (mA)
I_sleep = 0.05;      % Overnight low-power sleep current (mA)
I_idle  = 0.08;      % Daytime standby current (mA)
I_ble   = 0.04;      % Daily amortized BLE sync current (mA)

duty = linspace(0.02, 1.0, 100); % Duty cycle from 2% to 100%
I_avg = f_night .* (duty .* I_sense + (1 - duty) .* I_sleep) + f_day .* I_idle + I_ble;
days = (C_mah * eta) ./ (I_avg * 24);

figure('Name', 'Duty Cycle vs Battery Life', 'Color', 'w');
p = plot(duty * 100, days, 'LineWidth', 2); hold on;
yline(5, '--r', 'Minimum Target (5 Days)', 'LineWidth', 1.5);
xlabel('Overnight Sensor Duty Cycle (%)');
ylabel('Estimated Battery Life (Days)');
title('AuraSync Trade Study: Sensor Duty Cycle vs. Battery Longevity');
grid on;