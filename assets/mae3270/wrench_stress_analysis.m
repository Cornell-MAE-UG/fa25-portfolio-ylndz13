%% Socket wrench design evaluator
% Units: in, lbf, psi, lbf-in. Edit only this input section for iterations.
clear; clc; close all;

%% INPUTS
p.name = 'AL7075 T6';
p.L = 22;       % Beam length [in]
p.h = 0.45;     % Beam width [in]
p.b = 1.1;      % Beam thickness [in]
p.E = 10e6;     % Young's Modulus [psi]
p.nu = 0.33;    % Poisson's ratio
p.su = 66.7e3;  % tensile strength use yield or ultimate depending on material (psi)
p.KIC = 24.2e3; % fracture toughness (psi sqrt(in))
p.a = 0.04;     % crack depth [in]
p.F = 1.1;      % Approximate geometry factor; update for a/h
p.N = 1e5;      % numbers of cycles
p.sf = 30e3;   % Approx. lower edge of Granta 7075-T6 curve [psi] at 1e5 cycles, R=-1
p.rho = 0.1;    % Material density [lbm/in^3]
p.cost = 6;     % Cost [$/lbm]
p.recyclable = 'yes';
p.water = 'acceptable';
p.machinability = 'average';
p.X0 = 4;       % FoS for strength
p.XK = 2;       % FoS for crack growth
p.Xs = 1.5;     % FoS for fatigue stress
p.T_input = 600; % Fully reversed torque amplitude [lbf-in]
p.delta_min = 1.0; % Minimum required deflection [in]
p.make_plots = true;

%% Section properties and limits
assert(all([p.L p.h p.b p.E p.su p.KIC p.a p.F p.X0 p.XK p.Xs]>0));
has_fatigue_data = ~isnan(p.sf);
assert(~has_fatigue_data || (isfinite(p.sf) && p.sf > 0));
assert(p.a < p.h,'Crack depth must be less than h.');
A = p.b*p.h;
I_z = p.b*p.h^3/12;
S_z = I_z/(p.h/2);
alpha = p.a/p.h;
T_strength = p.su*S_z/p.X0;
T_fracture = p.KIC*S_z/(p.XK*p.F*sqrt(pi*p.a));
T_fatigue = p.sf*S_z/p.Xs;
limits = [T_strength T_fracture];
names = {'Strength','Fracture'};
if has_fatigue_data
    limits(end+1) = T_fatigue;
    names{end+1} = 'Fatigue';
end

% Minimum torque required to achieve target deflection
T_deflection_min = 3*p.E*I_z*p.delta_min/p.L^2;

[T_allow,idx] = min(limits);
if isempty(p.T_input), T = T_allow; else, T = abs(p.T_input); end
assert(isscalar(T) && isfinite(T));
P = T/p.L;

%% Stress, deflection and safety factors
x = linspace(0,p.L,301);
M = P*(p.L-x);
sigma_b = abs(M)/S_z;
sigma_max = max(sigma_b);
tau_max = 1.5*P/A;
v = P*x.^2.*(3*p.L-x)/(6*p.E*I_z);
delta = v(end);
KI = p.F*sigma_max*sqrt(pi*p.a);
X_actual = p.su/sigma_max;
X_k_actual = p.KIC/KI;
X_s_actual = p.sf/sigma_max; % R=-1, nominal stress amplitude
weight = p.rho*A*p.L;
material_cost = weight*p.cost;

%% Report
fprintf('\n--- Wrench design: %s ---\n',p.name);
fprintf('L = %.3f, h = %.3f, b = %.3f in\n',p.L,p.h,p.b);
fprintf('Applied torque = %.3f lbf-in\nApplied force = %.3f lbf\n',T,P);
fprintf('\nStress and deflection analysis\n');
fprintf('Area = %.6f in^2\nMoment of inertia = %.6f in^4\n',A,I_z);
fprintf('Load point deflection = %.4f in\n',delta);
fprintf('Max normal stress = %.3f ksi\nMax transverse shear = %.3f ksi\n',sigma_max/1000,tau_max/1000);
fprintf('K_I = %.3f ksi sqrt(in); a/h = %.4f; F = %.3f\n',KI/1000,alpha,p.F);
if ~isnan(p.delta_min), reportCheck('Minimum deflection',delta,p.delta_min,delta>=p.delta_min);
end

fprintf('\nSafety factor results (actual / required)\n');
reportCheck('Strength',X_actual,p.X0,X_actual>=p.X0);
reportCheck('Fracture',X_k_actual,p.XK,X_k_actual>=p.XK);
if has_fatigue_data
    reportCheck('Fatigue',X_s_actual,p.Xs,X_s_actual>=p.Xs);
    fprintf('Fatigue basis: %.0e cycles, R=-1, Sf = %.3f ksi\n',p.N,p.sf/1000);
else
    fprintf('Fatigue: PENDING Granta strength at %.0e cycles, R=-1\n',p.N);
end

fprintf('\nAllowable torque by criterion\n');
for k=1:numel(limits), fprintf('%s = %.3f lbf-in\n',names{k},limits(k)); end
fprintf('Lowest evaluated torque limit = %.3f lbf-in (%s)\n',T_allow,names{idx});

fprintf('\nDeflection requirement\n');
if ~isnan(p.delta_min)
    fprintf('Actual deflection at %.3f lbf-in = %.4f in\n',T,delta);
    fprintf('Minimum required deflection = %.3f in\n',p.delta_min);
    fprintf('Minimum torque to achieve deflection = %.3f lbf-in\n',T_deflection_min);
    if T_deflection_min <= T_allow
        fprintf('Target deflection achievable within evaluated limits: YES\n');
    else
        fprintf('Target deflection achievable within evaluated limits: NO\n');
    end
end

fprintf('\nOverall design evaluation\n');
design_pass = (isnan(p.delta_min) || delta >= p.delta_min) && ...
              X_actual >= p.X0 && ...
              X_k_actual >= p.XK;
if ~has_fatigue_data && design_pass
    fprintf('Overall mechanical design: PENDING fatigue input\n');
elseif design_pass && X_s_actual >= p.Xs
    fprintf('Overall mechanical design: PASS\n');
else
    fprintf('Overall mechanical design: FAIL\n');
end

fprintf('\nEnvironmental and economic factors\n');
fprintf('Weight = %.3f lb\nMaterial cost = $%.2f\n',weight,material_cost);
fprintf('Recyclable: %s\nFresh water resistance: %s\nMachinability: %s\n',p.recyclable,p.water,p.machinability);

%% Plots
if p.make_plots
    figure('Name','Handle analytical results','Color','w'); tiledlayout(3,1);
    nexttile; plot(x,M,'LineWidth',1.8); grid on; xlabel('Distance from drive [in]'); ylabel('Moment [lbf-in]');
    nexttile; plot(x,sigma_b/1000,'LineWidth',1.8); hold on;
    yline(p.su/p.X0/1000,'--','Strength limit');
    yline(p.KIC/(p.XK*p.F*sqrt(pi*p.a))/1000,'--','Fracture limit');
    if has_fatigue_data
        yline(p.sf/p.Xs/1000,'--','Fatigue limit');
    end
    grid on;
    xlabel('Distance from drive [in]'); ylabel('Bending stress [ksi]');
    nexttile; plot(x,v,'LineWidth',1.8); hold on; grid on;
    if ~isnan(p.delta_min), yline(p.delta_min,'--','Minimum tip deflection'); end
    xlabel('Distance from drive [in]'); ylabel('Deflection [in]');
end

% Assumptions: uniform rectangular cantilever, linear elastic small deflection,
% nominal bending, fixed drive, no local stress concentrations. Fracture uses
% approximate edge-crack factor; fatigue uses uncracked nominal stress at R=-1.
% Weight excludes drive. nu is retained for future analysis, not used here.
function reportCheck(label,actual,required,pass)
if pass, status='PASS'; else, status='FAIL'; end
fprintf('%s: %.3f / %.3f [%s]\n',label,actual,required,status);
end
