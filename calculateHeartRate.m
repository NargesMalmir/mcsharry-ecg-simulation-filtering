function hr = calculateHeartRate(ecg, fs)
    [~, r_peaks] = findpeaks(ecg, 'MinPeakHeight', max(ecg)*0.7, 'MinPeakDistance', fs*0.4);
    r_intervals = diff(r_peaks) / fs;
    avg_interval = mean(r_intervals);
    hr = 60 / avg_interval;
end