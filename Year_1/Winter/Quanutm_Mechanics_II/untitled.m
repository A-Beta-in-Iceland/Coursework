% Parameters
hbar = 1;    % Reduced Planck's constant (arbitrary units)
m = 1;       % Particle mass (arbitrary units)
R = 1;       % Radius of the circular motion (arbitrary units)
Phi_0 = 1;   % Magnetic flux quantum (arbitrary units)

% Flux range
Phi_B = linspace(0, 3*Phi_0, 500); % Flux values (up to 3 flux quanta)

% Compute ground state energy
E_ground = zeros(size(Phi_B)); % Preallocate for speed

for i = 1:length(Phi_B)
    % Compute the nearest integer angular momentum quantum number
    l = round(Phi_B(i) / Phi_0);
    % Compute ground state energy
    E_ground(i) = (hbar^2 / (2 * m * R^2)) * (-l + Phi_B(i) / Phi_0)^2;
end

% Plot ground state energy
figure;
plot(Phi_B / Phi_0, E_ground, 'LineWidth', 1.5);
xlabel('\Phi_B / \Phi_0', 'FontSize', 12);
ylabel('E', 'FontSize', 12);
title('Ground State Energy vs. Magnetic Flux', 'FontSize', 14);
grid on;
hold on;

for level = 1
    E = zeros(size(Phi_B)); % Preallocate for speed

    for i = 1:length(Phi_B)
        % Compute the nearest integer angular momentum quantum number
        l = round(Phi_B(i) / Phi_0) + level;
        % Compute ground state energy
        E(i) = (hbar^2 / (2 * m * R^2)) * (l - Phi_B(i) / Phi_0)^2;
    end
    plot(Phi_B / Phi_0, E_ground, 'LineWidth', 1.5);
    hold on
end
