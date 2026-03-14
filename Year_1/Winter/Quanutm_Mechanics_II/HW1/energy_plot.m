n=4
    % Parameters
    hbar = 1;    % Reduced Planck's constant (arbitrary units)
    m = 1;       % Particle mass (arbitrary units)
    R = 1;       % Radius of the circular motion (arbitrary units)
    Phi_0 = 1;   % Magnetic flux quantum (arbitrary units)
    
    % Flux range
    Phi_B = linspace(-3*Phi_0, 3*Phi_0, 2000); % Flux values (up to 3 flux quanta)
    
    % Compute ground state energy
    
    for i = 1:length(Phi_B)
        % Compute the nearest integer angular momentum quantum number
        l = round(Phi_B(i) / Phi_0 + (n -1)) ;
        l_2 = round(Phi_B(i) / Phi_0 - (n -1));
        % Compute ground state energy
        E_ground_1(i) = (hbar^2 / (2 * m * R^2)) * (-l + Phi_B(i) / Phi_0)^2;
        E_ground_2(i) = (hbar^2 / (2 * m * R^2)) * (-l_2 + Phi_B(i) / Phi_0)^2;
        E_ground(i) = min(E_ground_1(i), E_ground_2(i));
    end
    
    % Plot ground state energy
    scatter([Phi_B / Phi_0, Phi_B / Phi_0], [E_ground_1, E_ground_2], '.');
    xlabel('\Phi_B / \Phi_0', 'FontSize', 12);
    ylabel('E', 'FontSize', 12);
    grid on;
    hold on;



