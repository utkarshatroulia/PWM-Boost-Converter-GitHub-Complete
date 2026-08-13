clc;
clear;
close all;

%% PWM Boost Converter Analysis
% MATLAB model of a 12 V PWM boost converter.

%% Converter Parameters
Vin = 12;              % Input voltage (V)
L = 220e-6;            % Inductance (H)
C = 100e-6;            % Capacitance (F)
R = 10;                % Load resistance (Ohm)
fs = 50e3;             % Switching frequency (Hz)

%% Ideal Duty-Cycle Analysis
D = [0.25 0.50 0.75];

% Ideal continuous-conduction boost-converter relation:
% Vout = Vin / (1 - D)
Vout_ideal = Vin ./ (1 - D);

fprintf('========================================\n');
fprintf('        PWM BOOST CONVERTER ANALYSIS\n');
fprintf('========================================\n');
fprintf('Input Voltage       : %.2f V\n', Vin);
fprintf('Inductor            : %.2f uH\n', L*1e6);
fprintf('Capacitor           : %.2f uF\n', C*1e6);
fprintf('Load Resistance     : %.2f Ohm\n', R);
fprintf('Switching Frequency : %.2f kHz\n', fs/1e3);
fprintf('----------------------------------------\n');

for k = 1:numel(D)
    fprintf('Duty Cycle = %d%%  -->  Ideal Vout = %.2f V\n', ...
        D(k)*100, Vout_ideal(k));
end

fprintf('========================================\n');

%% Ideal Output Voltage vs Duty Cycle
figure('Name','Ideal Boost Converter Characteristic');
plot(D*100, Vout_ideal, '-o', 'LineWidth', 2, 'MarkerSize', 8);
grid on;
xlabel('Duty Cycle (%)');
ylabel('Ideal Output Voltage (V)');
title('Boost Converter: Ideal Output Voltage vs Duty Cycle');

%% Time-Domain Switching Simulation
D_sim = 0.50;
T = 1/fs;
t_end = 5e-3;
dt = T/100;
t = 0:dt:t_end;

iL = zeros(size(t));
vC = zeros(size(t));
pwm = zeros(size(t));

iL(1) = 0;
vC(1) = 0;

%% Numerical State Update
for n = 1:length(t)-1

    if mod(t(n), T) < D_sim*T
        pwm(n) = 1;
    else
        pwm(n) = 0;
    end

    if pwm(n) == 1
        % Switch ON: inductor is connected to the input.
        diL = Vin/L;
        dvC = -vC(n)/(R*C);
    else
        % Switch OFF: inductor transfers energy to the output.
        diL = (Vin - vC(n))/L;
        dvC = (iL(n) - vC(n)/R)/C;
    end

    % Forward-Euler integration
    iL(n+1) = iL(n) + diL*dt;
    vC(n+1) = vC(n) + dvC*dt;
end

pwm(end) = pwm(end-1);

%% PWM Waveform
figure('Name','PWM Waveform');
plot(t*1000, pwm, 'LineWidth', 1.5);
grid on;
xlabel('Time (ms)');
ylabel('PWM State');
title(sprintf('PWM Signal - %.0f%% Duty Cycle, %.0f kHz', ...
    D_sim*100, fs/1000));
ylim([-0.1 1.1]);

%% Inductor Current
figure('Name','Inductor Current');
plot(t*1000, iL, 'LineWidth', 1.5);
grid on;
xlabel('Time (ms)');
ylabel('Inductor Current (A)');
title('Boost Converter Inductor Current');

%% Output Voltage
figure('Name','Output Voltage');
plot(t*1000, vC, 'LineWidth', 1.5);
grid on;
xlabel('Time (ms)');
ylabel('Output Voltage (V)');
title(sprintf('Boost Converter Output Voltage - %.0f%% Duty Cycle', ...
    D_sim*100));

%% End of Analysis
