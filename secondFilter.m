clear all;
close all;
clc;


fs = 500;         
duration = 15;      
N = fs * duration;  
hr = 75;           
offSet = 0;         


waves = {'P', 'Q', 'R', 'S', 'T'};
values = { ...
    [-pi/3, 1.2, 0.2],    
    [-pi/12, -5.0, 0.08], 
    [0, 40.0, 0.1],       
    [pi/12, -7.5, 0.1], 
    [pi/2, 0.75, 0.35]   
};
params = struct();
for i = 1:length(waves)
    params.(waves{i}) = values{i};
end


[ecg_clean, t] = generateMcSharryECG(fs, N, hr, params, offSet);


signal_amplitude = max(abs(ecg_clean));
noise_amplitude = 0.15 * signal_amplitude;
gaussian_noise = noise_amplitude * randn(1, N);
ecg = ecg_clean + gaussian_noise;


fc = 40; 
[b, a] = butter(4, fc / (fs / 2), 'low');  
ecg_filtered = filtfilt(b, a, ecg);     

figure;
plot(t, ecg, 'b', 'LineWidth', 1.2); hold on;
plot(t, ecg_filtered, 'r', 'LineWidth', 1.5);
legend('Noisy ECG', 'Filtered ECG');
title('ECG Signal: Noisy vs. Filtered', 'FontSize', 14);
xlabel('Time (s)', 'FontSize', 12);
ylabel('Amplitude (mV)', 'FontSize', 12);
grid on;
xlim([0, 8]); 
