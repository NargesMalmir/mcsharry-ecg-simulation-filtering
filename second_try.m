function simple_mcsharry_ecg()
    % SIMPLE_MCSHARRY_ECG - Basic ECG simulation using McSharry model
    
    % Parameters
    fs = 500;       % Sampling frequency (Hz)
    duration = 5;   % Duration in seconds
    hr = 72;       % Heart rate (bpm)
    
    % PQRST parameters [theta, amplitude, width]
    params = struct(...
        'P', [-pi/3, 1.2, 0.25], ...
        'Q', [-pi/12, -5, 0.1], ...
        'R', [0, 30, 0.1], ...
        'S', [pi/12, -7.5, 0.1], ...
        'T', [pi/2, 0.75, 0.4]);
    
    % Generate ECG
    [ecg, t] = generate_ecg(fs, duration, hr, params);
    
    % Plot
    figure;
    plot(t, ecg, 'b', 'LineWidth', 1.5);
    title(sprintf('Simulated ECG (HR: %d bpm)', hr));
    xlabel('Time (s)');
    ylabel('Amplitude (mV)');
    grid on;
    xlim([0 3]); % Show first 3 seconds
end

function [ecg, t] = generate_ecg(fs, duration, hr, params)
    % GENERATE_ECG - Core ECG generation function
    
    N = fs * duration;      % Number of samples
    t = (0:N-1)/fs;        % Time vector
    omega = 2*pi*hr/60;    % Angular frequency
    
    % Initialize state variables
    x = 1; y = 0; z = 0;
    
    % Preallocate ECG array
    ecg = zeros(1, N);
    
    % Simple Euler integration (for simplicity)
    for i = 1:N
        % Calculate derivatives
        alpha = 1 - sqrt(x^2 + y^2);
        dx = alpha*x - omega*y;
        dy = alpha*y + omega*x;
        
        % Calculate dz from PQRST waves
        theta = atan2(y, x);
        dz = 0;
        
        waves = {'P', 'Q', 'R', 'S', 'T'};
        for j = 1:length(waves)
            wave = params.(waves{j});
            theta_i = wave(1);
            a_i = wave(2);
            b_i = wave(3);
            
            delta_theta = mod(theta - theta_i, 2*pi);
            if delta_theta > pi
                delta_theta = delta_theta - 2*pi;
            end
            
            dz = dz - a_i * delta_theta * exp(-delta_theta^2/(2*b_i^2));
        end
        
        % Update state variables (Euler method)
        x = x + (1/fs)*dx;
        y = y + (1/fs)*dy;
        z = z + (1/fs)*(dz - z); % Includes baseline correction
        
        ecg(i) = z;
    end
end