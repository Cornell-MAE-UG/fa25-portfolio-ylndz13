---
layout: coursework_report
published: true
title: "MAE 3270 Final Project: Designing An Indicating Torque Wrench"
permalink: /coursework/mae3270/
coursework: true
coursework_order: 2
course: MAE 3270 · Fall 2026
coursework_title: "MAE 3270 Final Project: Designing An Indicating Torque Wrench"
coursework_image: /assets/images/mae3270/optimized-normal-stress.png
coursework_summary: Analytical and finite element comparison of baseline and optimized torque wrench designs.
in_main: false
math: true
---
## 1. Introduction and design objectives

**Collaboration statement.** I completed this project independently and did not collaborate with other students.

I designed a non-ratcheting, horizontally indicating torque wrench with a nominal 3/8 in square drive and a rated torque of 600 lbf·in. The design objective was to make the handle deflect enough to indicate torque clearly while maintaining adequate margins against yielding, fracture and fatigue. I used a cantilever beam calculation in MATLAB to screen the handle geometry and ANSYS to compare the baseline and optimized models.

<div class="report-table" markdown="1" role="region" aria-label="Design targets" tabindex="0">

| Design criterion | Target |
|---|---:|
| Rated torque | 600 lbf·in |
| Tip deflection at rated torque | At least 1.00 in |
| Fully reversed loading | ±600 lbf·in for 100,000 cycles |
| Static strength safety factor | At least 2.0 |
| Fracture safety factor for an assumed 0.04 in crack | At least 2.0 |
| Fatigue stress safety factor | At least 1.5 |

</div>

Material selection also considered handle weight, stock cost, machinability, recyclability and corrosion resistance. The material choice was open. The MATLAB evaluation used a static safety factor of **4.0** as its screening target, while the project requirement listed in my notes is **2.0**.

![Isometric wrench diagram showing the drive, torque, transverse force, coordinate axes and handle dimensions]({{ '/assets/images/mae3270/wrench-isometric-geometry.png' | relative_url }})

*The drive transmits torque about the z-axis. The transverse force P acts at the free end. The diagram also identifies the strain-gauge location c measured from the drive reference.*

## 2. Analytical methodology

I modeled the handle as a uniform rectangular cantilever, with x measured from the drive toward the load and L measured from the drive reference to the load point. The top view defines h in the in-plane bending direction. The enlarged section defines b normal to that plane. The MATLAB model uses small-deflection, linear-elastic beam theory with an ideal fixed drive.

![Top view showing the tip force and drive torque, with an enlarged rectangular cross-section defining width h and thickness b]({{ '/assets/images/mae3270/wrench-top-view-and-section.png' | relative_url }})

### Bending moment and stress

A force $$P$$ at the end of the beam produces the rated torque $$T$$ over the moment arm $$L$$. The bending moment reaches its maximum at the drive, where $$x=0$$.

$$
\begin{aligned}
P &= \frac{T}{L}, & M(x) &= P(L-x),\\
A &= bh, & I &= \frac{bh^3}{12}, & S &= \frac{I}{h/2},\\
\sigma_b(x) &= \frac{M(x)}{S}, & \sigma_{b,\max} &= \frac{T}{S}.
\end{aligned}
$$

### Load-point deflection

For the linear-elastic beam with Young’s modulus $$E$$, the displacement magnitude $$v(x)$$ reaches $$\delta_{\mathrm{tip}}$$ at the loaded end.

$$
\begin{aligned}
v(x) &= \frac{P x^2(3L-x)}{6EI},\\
\delta_{\mathrm{tip}} &= v(L) = \frac{PL^3}{3EI} = \frac{TL^2}{3EI}.
\end{aligned}
$$

### Static strength, fracture and fatigue

The static screening factor $$X_o$$ uses the applicable yield or brittle failure strength $$\sigma_{\mathrm{lim}}$$. The local FEM yield check uses von Mises stress and the yield strength of the material at the peak location. The fracture calculation estimates mode-I stress intensity $$K_I$$ using a crack depth of $$a=0.04\,\mathrm{in}$$, an approximate geometry factor of $$F=1.1$$ and nominal tensile stress $$\sigma$$. For fatigue, $$S_f(N,R)$$ is the material’s stress amplitude at $$N=10^5$$ cycles and load ratio $$R=-1$$.

$$
\begin{aligned}
X_o &= \frac{\sigma_{\mathrm{lim}}}{\sigma_{b,\max}},\\
K_I &= F\sigma\sqrt{\pi a}, & X_K &= \frac{K_{IC}}{K_I},\\
\sigma_a &= \frac{T}{S}, & X_S &= \frac{S_f(N,R)}{\sigma_a}.
\end{aligned}
$$

### Weight and stock cost

The stock estimate uses the material weight per unit volume $$\rho$$ and price per pound $$c_{\mathrm{stock}}$$.

$$
W = \rho A L, \qquad C_{\mathrm{stock}} = W c_{\mathrm{stock}}.
$$

The beam model estimates global flexibility and nominal stress. The ANSYS contours show how the drive geometry and restraint affect the local stress field. The fracture formula uses an approximate crack geometry factor and the fatigue formula uses the uncracked nominal stress amplitude.

## 3. Baseline design analysis

The baseline provides a reference for evaluating whether the optimized handle improves sensitivity. The original project notes give a hand-calculated deflection of 0.421 in and approximate stock estimates of 1.04 lb and $6.26. The ANSYS model predicts a deflection of 0.44682 in and places the maximum absolute longitudinal stress at the drive. Both deflection estimates fall below the 1.00 in requirement, providing the starting point for the redesign. Section 5.1 gives the FEM contours and comparison.

The baseline drawing specifies M4 steel and a 16.000 in drive-to-tip span with a 0.500 × 0.450 in rectangular section. The top view identifies the 0.450 in in-plane bending dimension. The side view shows the nominal 3/8 in square drive and its 0.500 in projection.

![Shaded isometric CAD render of the baseline wrench]({{ '/assets/images/mae3270/baseline-cad-render.png' | relative_url }})

[![Dimensioned baseline M4 steel wrench drawing with isometric, front, side and top views]({{ '/assets/images/mae3270/baseline-wrench-drawing.png' | relative_url }})]({{ '/assets/images/mae3270/baseline-wrench-drawing.png' | relative_url }})

## 4. Design iteration and material selection

### 4.1 Material screening

I selected 7075-T6 aluminum for the optimized handle. The selected inputs combine a modulus of 10.0 Msi and density of $$0.100\,\mathrm{lb}/\mathrm{in}^3$$ with a strength input of 66.7 ksi. The low handle weight and the predicted deflection made this alloy a candidate for the design. The strength, toughness and fatigue values used in the calculation need to match the material condition and loading in the model. Section 5.2 lists those inputs and the economic and environmental factors.

### 4.2 Geometry screening in MATLAB

I used the script to evaluate the influence of handle length and rectangular section dimensions at fixed rated torque. The equations identify the most effective changes. Tip deflection grows with $$L^2$$ and is inversely proportional to $$h^3$$. Nominal bending stress grows as $$h$$ decreases, in proportion to $$1/h^2$$. Increasing $$L$$ raises deflection while leaving the nominal root moment equal to the rated torque, provided the applied force is adjusted to $$P=T/L$$. Decreasing $$h$$ therefore improves sensitivity at a greater stress penalty than increasing $$L$$.

### 4.3 Selected design

The selected configuration is 22.00 in long with a 0.45 × 1.10 in handle section. At 600 lbf·in the beam model predicts **1.1588 in** of tip deflection and **16.16 ksi** nominal root stress. This geometry clears the analytical deflection target with nominal static and fracture screening factors of 4.13 and 3.84, respectively. The ANSYS comparison in Section 5.2 evaluates the higher local stress near the drive.

## 5. Results and reflection

### 5.1 The Baseline Design

#### 5.1.1 Results

ANSYS fixes 17 faces at the square drive and applies a ramped force of 37.5 lbf in the negative global Y direction to one face at the handle tip. The force corresponds to 600 lbf·in over the 16.00 in drive-to-tip span.

[![Baseline ANSYS fixed support scoped to 17 drive faces]({{ '/assets/images/mae3270/baseline-ansys-setup-fixed-support.png' | relative_url }})]({{ '/assets/images/mae3270/baseline-ansys-setup-fixed-support.png' | relative_url }})

[![Baseline ANSYS force of 37.5 lbf in negative global Y applied to one tip face]({{ '/assets/images/mae3270/baseline-ansys-setup-force.png' | relative_url }})]({{ '/assets/images/mae3270/baseline-ansys-setup-force.png' | relative_url }})

<div class="report-table report-table-wide" markdown="1" role="region" aria-label="Baseline results" tabindex="0">

| Method | Maximum longitudinal normal stress | Load-point deflection |
|:---|:---|:---|
| Hand calculation | 35.56 ksi nominal outer-fiber stress | 0.421 in |
| ANSYS FEM | +109.99 ksi in tension, −119.12 ksi in compression | 0.44682 in total |

</div>

The hand-calculated baseline deflection of 0.421 in comes from the project notes. The revised drawing changes the section orientation, so I recalculated the nominal stress using its dimensions. For the stress calculation, I used the drawing’s in-plane section width $$h=0.450\,\mathrm{in}$$ and out-of-plane thickness $$b=0.500\,\mathrm{in}$$. The nominal peak is at the drive.

$$
\sigma_{b,\max}
= \frac{6T}{bh^2}
= \frac{6(600\,\mathrm{lbf}\cdot\mathrm{in})}{(0.500\,\mathrm{in})(0.450\,\mathrm{in})^2}
= 35.56\,\mathrm{ksi}.
$$

In ANSYS, the reported longitudinal stress is the global X-axis normal stress. Its largest absolute value is 119.12 ksi, in compression at the drive. The maximum displacement occurs at the loaded end.

The baseline path follows the compressive side of the handle. Stress changes from −34.379 ksi at the start of the path near the drive to −0.108 ksi near the loaded tip. The nearly linear trend is consistent with the decreasing bending moment along the handle. Path distances are measured from the first sample.

![Baseline ANSYS longitudinal normal stress sampled along the compressive side of the handle]({{ '/assets/images/mae3270/baseline-normal-stress-path.png' | relative_url }})

![Baseline ANSYS equivalent von Mises stress along the handle path]({{ '/assets/images/mae3270/baseline-von-mises-path.png' | relative_url }})

![Baseline ANSYS X-axis normal stress contour]({{ '/assets/images/mae3270/baseline-normal-stress.png' | relative_url }})

![Baseline ANSYS total deformation contour]({{ '/assets/images/mae3270/baseline-deformation.png' | relative_url }})

#### 5.1.2 Questions

**1. Maximum normal stress.** The hand calculation gives a nominal outer-fiber bending stress. The baseline path shows the same broad bending trend, with compression easing toward zero at the loaded end. The full-model contour also records a localized peak at the drive, where the geometry changes and the fixed restraint transfers the load. A quantitative beam-to-FEM check should compare stresses at the same section and account for the offset between the start of the path and the drive axis.

**2. Load-point displacement.** The FEM result of 0.44682 in is 0.02582 in, or 6.1%, above the hand result of 0.421 in. Both results fall short of the 1.00 in requirement. The beam calculation assumes a uniform section and idealizes the support and load locations. The actual drive geometry, the effective unsupported span and the finite load application region can change the stiffness and lever arm. Matching those details between the models would help identify which accounts for the difference.

### 5.2 Optimized Design

#### 5.2.1 Results

##### 1. CAD model and dimensions

The optimized drawing specifies a 22.000 in drive-to-tip span, a 0.450 × 1.100 in rectangular section, and a nominal 3/8 in square drive with a 0.500 in projection.

![Shaded isometric CAD render of the optimized wrench]({{ '/assets/images/mae3270/optimized-cad-render.png' | relative_url }})

[![Dimensioned optimized 7075-T6 aluminum wrench drawing with isometric, front, side and top views]({{ '/assets/images/mae3270/optimized-wrench-drawing.png' | relative_url }})]({{ '/assets/images/mae3270/optimized-wrench-drawing.png' | relative_url }})

##### 2. Material properties

I selected 7075-T6 aluminum for the handle. The analytical model used the following inputs.

<div class="report-table" markdown="1" role="region" aria-label="Material properties" tabindex="0">

| Property | MATLAB input |
|---|---:|
| Young’s modulus | 10.0 Msi |
| Poisson’s ratio | 0.33 |
| Strength used for the static calculation | 66.7 ksi |
| Modeled fracture toughness | $$24.2\,\mathrm{ksi}\sqrt{\mathrm{in}}$$ |
| Density | $$0.100\,\mathrm{lb}/\mathrm{in}^3$$ |
| Stock cost assumption | $6.00/lb |

</div>

The Granta material record gives a fracture toughness range of $$24.2\text{–}24.4\,\mathrm{ksi}\sqrt{\mathrm{in}}$$. I used the lower bound, $$24.2\,\mathrm{ksi}\sqrt{\mathrm{in}}$$, for the fracture safety factor.

![Granta fracture toughness range for 7075-T6 aluminum, 24.2 to 24.4 ksi square-root inches]({{ '/assets/images/mae3270/granta-7075-t6-fracture-toughness.png' | relative_url }})

The Granta stress-amplitude curve for 7075-T6 at fully reversed loading gives approximately 30–37 ksi at 100,000 cycles. I used the approximate lower edge, 30 ksi, for fatigue screening. The tabulated values above the chart correspond to 10 million cycles.

![Granta fatigue strength versus cycle count for 7075-T6 at a stress ratio of −1]({{ '/assets/images/mae3270/granta-7075-t6-fatigue-curve.png' | relative_url }})

##### 3. FEM loading and boundary conditions

ANSYS fixes 17 faces at the square drive and applies a ramped 27.3 lbf transverse force in the negative global Z direction to one face at the handle tip. The force agrees with the nominal beam load of 27.27 lbf calculated from 600 lbf·in over the 22.00 in drive-to-tip span.

[![Optimized ANSYS fixed support scoped to 17 drive faces]({{ '/assets/images/mae3270/optimized-ansys-setup-fixed-support.png' | relative_url }})]({{ '/assets/images/mae3270/optimized-ansys-setup-fixed-support.png' | relative_url }})

[![Optimized ANSYS force of 27.3 lbf in negative global Z applied to one tip face]({{ '/assets/images/mae3270/optimized-ansys-setup-force.png' | relative_url }})]({{ '/assets/images/mae3270/optimized-ansys-setup-force.png' | relative_url }})

##### 4. FEM normal stress along the handle

The optimized path samples global X-axis normal stress on the compressive side of the handle. It starts at −7.288 ksi, reaches −15.700 ksi at 0.653 in along the path, and then trends toward zero, reaching −0.155 ksi near the tip. The stress changes rapidly near the drive and follows the expected bending trend over most of the remaining span. The full-model contour below records the separate local extrema near the drive.

![Optimized ANSYS longitudinal normal stress sampled along the compressive side of the handle]({{ '/assets/images/mae3270/optimized-normal-stress-path.png' | relative_url }})

![Optimized ANSYS X-axis normal stress contour with tensile and compressive peaks near the drive]({{ '/assets/images/mae3270/optimized-normal-stress.png' | relative_url }})

##### 5. FEM stress and deflection

<div class="report-table" markdown="1" role="region" aria-label="Optimized FEM results" tabindex="0">

| Result | Optimized ANSYS model |
|---|---:|
| Maximum tensile normal stress | +77.087 ksi |
| Most compressive normal stress | −75.592 ksi |
| Maximum absolute normal stress | 77.087 ksi |
| Total deflection at loaded end | 1.3051 in |

</div>

The optimized FEM result exceeds the minimum deflection by 0.3051 in and gives 2.92 times the baseline FEM deflection. The MATLAB beam model predicts 1.1588 in at the tip, and the FEM result is about 12.6% higher. Using total tip displacement at nominal rated torque gives an estimated sensitivity of 0.002175 in/(lbf·in). A current directional deformation result would give the sensitivity along the load direction. The stress contour reports the longitudinal extrema for this load case. The optimized von Mises path gives 14.768 ksi at 1.9604 in from the path start. If the 66.7 ksi input is the applicable yield strength, the static safety factor at that section is 4.52.

![Optimized ANSYS total deformation contour showing the maximum at the loaded tip]({{ '/assets/images/mae3270/optimized-deformation.png' | relative_url }})

##### 6. Weight, cost and material considerations

The 22.00 × 0.45 × 1.10 in rectangular handle has an estimated weight of **1.089 lb** and an estimated material cost of **$6.53 USD** at $6.00/lb. These estimates cover the prismatic handle stock. The drive, machining labor, scrap and finishing would affect the finished weight or production cost. The material inputs list the aluminum as recyclable, its machinability as average and its freshwater corrosion resistance as acceptable. A production design would also need a finish suited to the expected exposure, especially if the wrench will see salt or frequent moisture.

![Optimized ANSYS equivalent von Mises stress along the handle path]({{ '/assets/images/mae3270/optimized-von-mises-path.png' | relative_url }})

##### Fracture screening using ANSYS normal stress

At the same section, the ANSYS longitudinal normal stress is −14.765 ksi under the modeled load. Assuming linear-elastic load reversal, the opening stress for a transverse crack is +14.765 ksi. Applying the assumed 0.040 in edge crack and the report’s approximate geometry factor gives

$$
K_I \approx 1.1(14.765\,\mathrm{ksi})\sqrt{\pi(0.040\,\mathrm{in})}
=5.76\,\mathrm{ksi}\sqrt{\mathrm{in}}, \qquad
X_K\approx \frac{24.2}{5.76}=4.20.
$$

The sampled section clears the target of 2.0 in this screening calculation. It uses stress extracted from the uncracked ANSYS model. The stress intensity is calculated analytically from the sampled normal stress. Fracture at the drive transition and its sensitivity to mesh refinement remain unverified.

##### Optimized fatigue analysis

The handle must withstand 100,000 cycles of fully reversed torque between −600 and +600 lbf·in, corresponding to a nominal tip force of ±27.27 lbf in the beam model. To evaluate fatigue at a candidate crack-initiation site, I would extract the signed longitudinal stress at the **same location** under each load direction. For the drive transition, that location should be selected from the physical fillet geometry and checked for mesh convergence. The two load states give the stress amplitude and mean stress at that site.

$$
\begin{aligned}
\sigma_a(x) &= \frac{|\sigma_{+}(x)-\sigma_{-}(x)|}{2},\\
\sigma_m(x) &= \frac{\sigma_{+}(x)+\sigma_{-}(x)}{2},\\
X_S(x) &= \frac{S_f(10^5,-1)}{\sigma_a(x)}
\quad \text{for fully reversed local stress.}
\end{aligned}
$$

The optimized ANSYS path reports $$-14.765\,\mathrm{ksi}$$ at 1.9604 in from the start of the path. Assuming linear-elastic behavior and unchanged restraints, reversing the load gives $$+14.765\,\mathrm{ksi}$$ at the same location, with zero mean stress and an amplitude of $$14.765\,\mathrm{ksi}$$. The reversed value is inferred from linearity.

The minimum material fatigue strength for a factor of 1.5 at this sampled section is $$1.5(14.765)=22.15\,\mathrm{ksi}$$. The nominal beam screen similarly requires $$1.5(16.16)\approx24.24\,\mathrm{ksi}$$. The 30 ksi Granta input gives a nominal beam safety factor of $$30/16.16\approx1.86$$ and a sampled ANSYS-based factor of $$30/14.765\approx2.03$$. Both exceed 1.5 for the sections evaluated.

##### Design requirement verification

The ANSYS-based safety factors use stresses sampled 1.9604 in from the start of the optimized handle path. The preliminary static, fracture and fatigue factors exceed their targets at that section. The drive transition still needs a separate assessment.

<div class="report-table report-table-wide" markdown="1" role="region" aria-label="Design requirement verification" tabindex="0">

| Criterion | Target | Optimized beam model | Optimized ANSYS-based result |
|:---|---:|:---|:---|
| Tip deflection | $$\geq 1.00\,\mathrm{in}$$ | 1.1588 in | 1.3051 in |
| Static strength safety factor | $$\geq 2.0$$ | 4.13 using the 66.7 ksi input | **4.52** using sampled von Mises stress, assuming 66.7 ksi yield strength |
| Fracture safety factor | $$\geq 2.0$$ | 3.84 for the assumed edge crack | **4.20** using sampled normal stress and the analytical 0.040 in edge-crack model |
| Fatigue stress safety factor | $$\geq 1.5$$ at 100,000 cycles | 1.86 using the nominal beam stress and Granta curve | **2.03** using the sampled stress amplitude and Granta curve |

</div>

#### 5.2.2 Reflection

**1. What would I consider before manufacturing and selling it?** I would evaluate calibration accuracy, repeatability and overload behavior because both the wrench and the fastener can be damaged by incorrect torque. I would test grip comfort and scale readability with gloves, compare machining and finishing costs at the intended production volume, and consider repairability, scrap recovery and packaging.

**2. What else would I need to know?** I would need to learn how to specify tolerances and surface finishes at the drive, select a manufacturing route, and estimate tooling, cycle time, scrap and inspection costs. I would also need to develop a test plan for calibration, repeated loading, overload and wear, and use those measurements to check the FEM model.

**3. How would I acquire that knowledge?** I would review the applicable hand torque tool standards through the engineering library, discuss the drawing with machinists and tooling suppliers, and work with a metrology lab to learn how torque tools are calibrated. I would build and test a prototype with a more experienced engineer, then use the results and supplier quotes to revise the tolerances and cost estimate.

**4. Why is lifelong learning essential?** Engineering decisions depend on manufacturing methods, measurement tools and standards that change throughout a career. I want to build a habit of reviewing what I learned from each test, keeping a record of assumptions that turned out to be wrong, and seeking feedback and training when a project exposes a gap in my skills.

## 6. Conclusions and future work

The optimized wrench increases FEM tip deflection from 0.44682 to 1.3051 in, clearing the 1.00 in target by 0.3051 in. The latest contours report peak absolute X-axis normal stresses of 119.12 ksi for the baseline and 77.087 ksi for the optimized design.

I would confirm the material assignments, refine the drive mesh, and evaluate stresses at defined locations on the drive transition. With verified fatigue and fracture inputs, I would evaluate the drive transition and validate a prototype through rated-load deflection, calibration and cyclic testing.

## Appendix

[Download the MATLAB wrench stress analysis script]({{ '/assets/mae3270/wrench_stress_analysis.m' | relative_url }}).

<details class="matlab-source" markdown="1">
<summary>View full MATLAB code</summary>

```matlab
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
```

</details>

For the selected rectangular handle, the section properties and nominal tip load are

$$
\begin{aligned}
A &= 0.4950\,\mathrm{in}^2, & I &= 0.008353\,\mathrm{in}^4,\\
S &= 0.037125\,\mathrm{in}^3, &
P &= \frac{600\,\mathrm{lbf}\cdot\mathrm{in}}{22\,\mathrm{in}}
   = 27.27\,\mathrm{lbf}.
\end{aligned}
$$

Using the same nominal span, the beam model gives the torque required to reach the target tip deflection.

$$
T_{\delta,\min} = \frac{3EI\delta_{\min}}{L^2}
= 517.76\,\mathrm{lbf}\cdot\mathrm{in}
\qquad (\delta_{\min}=1.00\,\mathrm{in}).
$$

The revised drawing dimensions the span from the drive axis to the tip. The physical moment arm is measured from the drive axis to the force line of action.
