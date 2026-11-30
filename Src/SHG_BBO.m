
%% Second Harmonic Generation in BBO
% Type-I Phase Matching (oo -> e)
% Undepleted Pump Approximation
% BBO Sellmeier Equations
% Based on Boyd: Nonlinear Optics
%
% Assumptions:
% Monochromatic plane waves
% Undepleted fundamental wave
% Lossless nonlinear medium
% No diffraction or spatial walk-off
% Room-temperature Sellmeier coefficients

clear;
clc;
close all;

%% 1. Physical Constants

c = 299792458;
eps0 = 8.854187817e-12;

%% 2. Fundamental and Second-Harmonic Waves

lambda1 = 1064e-9;
lambda2 = lambda1/2;

omega = 2*pi*c/lambda1;

lambda1_um = lambda1*1e6;
lambda2_um = lambda2*1e6;

%% 3. BBO Sellmeier Equations
% Wavelength is expressed in micrometers.

no1 = sqrt(2.7359 + ...
    0.01878/(lambda1_um^2 - 0.01822) ...
    - 0.01354*lambda1_um^2);

no2 = sqrt(2.7359 + ...
    0.01878/(lambda2_um^2 - 0.01822) ...
    - 0.01354*lambda2_um^2);

ne1 = sqrt(2.3753 + ...
    0.01224/(lambda1_um^2 - 0.01667) ...
    - 0.01516*lambda1_um^2);

ne2 = sqrt(2.3753 + ...
    0.01224/(lambda2_um^2 - 0.01667) ...
    - 0.01516*lambda2_um^2);

%% 4. Type-I Phase Matching (oo -> e)
% theta: angle between propagation direction and optic axis

neff = @(theta) 1 ./ sqrt( ...
    cosd(theta).^2/no2^2 + ...
    sind(theta).^2/ne2^2);

% Phase-matching condition:
% n_e,eff(2w) = n_o(w)

theta_pm = fzero( ...
    @(theta) neff(theta)-no1,[0 90]);

n2_pm = neff(theta_pm);

% Wave vectors

k1 = no1*omega/c;
k2_pm = n2_pm*2*omega/c;

% Boyd convention

Delta_k_pm = 2*k1-k2_pm;

%% 5. Nonlinear Medium Parameters

L = 1e-3;
I1 = 1e8;

% BBO nonlinear tensor coefficients

d22 = -2.2e-12;
d31 = 0.08e-12;

% Azimuthal angle

phi = 90;

% Effective nonlinear coefficient at phase matching

deff_pm = d31*sind(theta_pm) ...
    - d22*cosd(theta_pm)*sind(3*phi);

%% 6. Phase-Matching Factor

x = Delta_k_pm*L/2;

if abs(x) < 1e-12
    phase_factor = 1;
else
    phase_factor = (sin(x)/x)^2;
end

%% 7. Second-Harmonic Intensity

I2 = (2*omega^2*deff_pm^2*L^2 / ...
    (eps0*c^3*no1^2*n2_pm)) ...
    * I1^2 * phase_factor;

% Intensity conversion ratio

eta = I2/I1;

%% 8. Display Numerical Results

fprintf('BBO SECOND HARMONIC GENERATION\n');
fprintf('------------------------------------\n');

fprintf('Fundamental wavelength       : %.2f nm\n',lambda1*1e9);
fprintf('Second harmonic wavelength   : %.2f nm\n',lambda2*1e9);

fprintf('Ordinary index at fundamental: %.6f\n',no1);
fprintf('Ordinary index at SH         : %.6f\n',no2);

fprintf('Extraordinary index at fundamental: %.6f\n',ne1);
fprintf('Extraordinary index at SH         : %.6f\n',ne2);

fprintf('\nPHASE MATCHING\n');
fprintf('------------------------------------\n');

fprintf('Phase matching angle         : %.6f deg\n',theta_pm);
fprintf('Effective SH refractive index: %.6f\n',n2_pm);
fprintf('Phase mismatch               : %.6e m^-1\n',Delta_k_pm);

fprintf('\nNONLINEAR MEDIUM PARAMETERS\n');
fprintf('------------------------------------\n');

fprintf('d22                           : %.3f pm/V\n',d22*1e12);
fprintf('d31                           : %.3f pm/V\n',d31*1e12);
fprintf('Azimuthal angle               : %.2f deg\n',phi);
fprintf('Effective nonlinear coefficient: %.6f pm/V\n',deff_pm*1e12);

fprintf('Crystal length                : %.2f mm\n',L*1e3);
fprintf('Fundamental intensity         : %.4e W/m^2\n',I1);

fprintf('\nSHG OUTPUT\n');
fprintf('------------------------------------\n');

fprintf('Second harmonic intensity     : %.4e W/m^2\n',I2);
fprintf('Phase matching factor         : %.8f\n',phase_factor);
fprintf('Intensity conversion ratio    : %.6e\n',eta);
fprintf('Intensity conversion ratio    : %.6f %%\n',eta*100);

%% 9. Results Folder

if ~exist('Results','dir')
    mkdir('Results');
end

%% 10. Angular Scan

theta_values = linspace(0,90,10001);

neff_values = neff(theta_values);

k2_values = 2*omega*neff_values/c;

% Boyd phase mismatch convention

Delta_k_values = 2*k1-k2_values;

%% 11. Angular Phase-Matching Factor

x_values = Delta_k_values*L/2;

phase_factors = ones(size(x_values));

idx = abs(x_values) >= 1e-12;

phase_factors(idx) = ...
    (sin(x_values(idx))./x_values(idx)).^2;

%% 12. Angular Dependence of Effective Nonlinearity

deff_values = d31.*sind(theta_values) ...
    - d22.*cosd(theta_values).*sind(3*phi);

%% 13. SHG Intensity vs Angle

I2_angle = (2*omega^2*deff_values.^2*L^2 ./ ...
    (eps0*c^3*no1^2.*neff_values)) ...
    .* I1^2 .* phase_factors;

%% 14. Plot: Phase-Matching Factor

figure('Color','w');

plot(theta_values,phase_factors,'LineWidth',2);

hold on;
xline(theta_pm,'--r','LineWidth',1.2);

grid on;
box on;

xlabel('Crystal Angle (degrees)');
ylabel('Phase-Matching Factor');

title('Phase-Matching Factor in BBO');

set(gca,'FontSize',11,'LineWidth',1);

exportgraphics(gcf, ...
    'Results/BBO_Phase_Matching_Factor.png', ...
    'Resolution',300);

%% 15. Plot: SHG Intensity vs Crystal Angle

figure('Color','w');

plot(theta_values,I2_angle,'LineWidth',2);

hold on;
xline(theta_pm,'--r','LineWidth',1.2);

grid on;
box on;

xlabel('Crystal Angle (degrees)');
ylabel('Second-Harmonic Intensity (W/m^2)');

title('SHG Intensity vs Crystal Angle');

set(gca,'FontSize',11,'LineWidth',1);

exportgraphics(gcf, ...
    'Results/BBO_SHG_vs_Angle.png', ...
    'Resolution',300);

%% 16. Numerical Validation

[maximum_intensity,index_max] = max(I2_angle);

theta_max = theta_values(index_max);

fprintf('\nNUMERICAL VALIDATION\n');
fprintf('------------------------------------\n');

fprintf('Calculated phase-matching angle: %.6f deg\n',theta_pm);
fprintf('Residual phase mismatch        : %.6e m^-1\n',Delta_k_pm);

fprintf('SHG intensity at phase matching: %.4e W/m^2\n',I2);

fprintf('Maximum sampled SHG intensity  : %.4e W/m^2\n',maximum_intensity);
fprintf('Angle of maximum sampled SHG   : %.6f deg\n',theta_max);

fprintf('\nSimulation completed successfully.\n');
