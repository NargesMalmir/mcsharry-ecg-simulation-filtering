function [dx, dy, dz] = mcSharryDerivatives(x, y, z, omega, P, Q, R, S, T, z0)
    alpha = 1 - sqrt(x^2 + y^2);
    dx = alpha * x - omega * y;
    dy = alpha * y + omega * x;
    theta = atan2(y, x);
    dz = 0;
    waves = {P, Q, R, S, T};
    for i = 1:length(waves)
        wave = waves{i};
        theta_i = wave(1);
        a_i = wave(2);
        b_i = wave(3);
        delta_theta = mod(theta - theta_i, 2*pi);
        if delta_theta > pi
            delta_theta = delta_theta - 2*pi;
        end
        dz = dz - a_i * delta_theta * exp(-delta_theta^2 / (2*b_i^2));
    end
    dz = dz - (z - z0);
end
