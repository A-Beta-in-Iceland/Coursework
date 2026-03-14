n=1
% Parameters
hbar = 1;    % Reduced Planck's constant (arbitrary units)
m = 1;       % Particle mass (arbitrary units)
R = 1;       % Radius of the circular motion (arbitrary units)
Phi_0 = 1;   % Magnetic flux quantum (arbitrary units)
pi = 3.14;
% Flux range
Phi_B = linspace(-3*Phi_0/2, 3*Phi_0/2, 2000); % Flux values (up to 3 flux quanta)

% Compute ground state energy

for i = 1:length(Phi_B)
    % Compute the nearest integer angular momentum quantum number
    l_1(i) = round(Phi_B(i) / Phi_0 + (n -1)) ;
    l_2(i) = round(Phi_B(i) / Phi_0 - (n -1));
    % Compute ground state energy
    current_1(i) = (-hbar / (2 * m * pi * R^2)) * (-l_1(i) + Phi_B(i) / Phi_0);
    current_2(i) = (-hbar^2 / (2 * m *  pi* R^2)) * (-l_2(i) + Phi_B(i) / Phi_0);
    current(i) = min(current_1(i), current_2(i));
end

% Plot ground state energy
% scatter([Phi_B / Phi_0, Phi_B / Phi_0], [current_1, current_2], '.');
scatter(Phi_B / Phi_0, current_1, '.');

xlabel('\Phi_B / \Phi_0', 'FontSize', 12);
ylabel('Current (I)', 'FontSize', 12);
grid on;
hold on;