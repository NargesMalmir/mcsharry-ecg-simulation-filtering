clear all;
close all;
clc;

fs = 500;          
duration = 15;     
N = fs * duration; 
hr = 75;          
offSet = 0;       

waves = {'P', 'Q', 'R', 'S', 'T'};
values = {[-pi/3, 1.2, 0.2], [-pi/12, -5.0, 0.1], [0, 30.0, 0.1], [pi/12, -7.5, 0.1], [pi/2, 0.75, 0.4]};
params = struct();

for i = 1:length(waves)
    params.(waves{i}) = values{i};
end


[ecg, t] = generateMcSharryECG(fs, N, hr, params, offSet);


hr_calculated = calculateHeartRate(ecg, fs);
fprintf('Target HR: %d BPM | Calculated HR: %.2f BPM\n', hr, hr_calculated);

figure;
plot(t, ecg, 'b', 'LineWidth', 1.5);
title('Normal ECG (75 BPM)', 'FontSize', 12);
xlabel('Time (s)', 'FontSize', 10);
ylabel('Amplitude (mV)', 'FontSize', 10);
grid on;
xlim([0, 10]);



