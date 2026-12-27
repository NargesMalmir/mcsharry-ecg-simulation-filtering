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
    [-pi/12, -5.0, 0.1], 
    [0, 30.0, 0.1],      
    [pi/12, -7.5, 0.1],  
    [pi/2, 0.75, 0.4]   
};
params = struct();

for i = 1:length(waves)
    params.(waves{i}) = values{i};
end


[ecg_clean, t] = generateMcSharryECG(fs, N, hr, params, offSet);

noise_freq = 50;                          
signal_amplitude = max(abs(ecg_clean));    
noise_amplitude = 0.2 * signal_amplitude;  
noise_50hz = noise_amplitude * sin(2*pi*noise_freq*t);
ecg_noisy = ecg_clean + noise_50hz;


wo = 50/(fs/2); 
bw = wo/35;   
[b, a] = iirnotch(wo, bw);


ecg_filtered = filtfilt(b, a, ecg_noisy);


figure;
plot(t, ecg_noisy, 'b', t, ecg_filtered, 'r', 'LineWidth', 1.5);
title('ECG: Noisy (blue) vs Filtered (red)');
xlabel('Time (s)');
ylabel('Amplitude (mV)');
legend('Noisy ECG', 'Filtered ECG');
grid on;
xlim([0, 8]); 

