function [x_new, y_new, z_new] = rk4Step(x, y, z, h, omega, P, Q, R, S, T, z0)
    [dx1, dy1, dz1] = mcSharryDerivatives(x, y, z, omega, P, Q, R, S, T, z0);
    [dx2, dy2, dz2] = mcSharryDerivatives(x + 0.5*h*dx1, y + 0.5*h*dy1, z + 0.5*h*dz1, omega, P, Q, R, S, T, z0);
    [dx3, dy3, dz3] = mcSharryDerivatives(x + 0.5*h*dx2, y + 0.5*h*dy2, z + 0.5*h*dz2, omega, P, Q, R, S, T, z0);
    [dx4, dy4, dz4] = mcSharryDerivatives(x + h*dx3, y + h*dy3, z + h*dz3, omega, P, Q, R, S, T, z0);
    x_new = x + (h/6) * (dx1 + 2*dx2 + 2*dx3 + dx4);
    y_new = y + (h/6) * (dy1 + 2*dy2 + 2*dy3 + dy4);
    z_new = z + (h/6) * (dz1 + 2*dz2 + 2*dz3 + dz4);
end
