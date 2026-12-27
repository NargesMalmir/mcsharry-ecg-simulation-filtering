function [ecg, t] = generateMcSharryECG(fs, N, hr, params, z0)
    x = 1; y = 0; z = 0;
    f = hr/60;
    omega = 2*pi*f;
    h = 1/fs;
    t = (0:N-1) * h;
    ecg = zeros(1, N);
    for i = 1:N
        [x, y, z] = rk4Step(x, y, z, h, omega, ...
            params.P, params.Q, params.R, params.S, params.T, z0);
        ecg(i) = z;
    end
end
