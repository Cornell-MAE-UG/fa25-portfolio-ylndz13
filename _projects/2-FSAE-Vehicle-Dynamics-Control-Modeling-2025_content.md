---
layout: project
title: FSAE Vehicle Dynamics Controls
subtitle: Vehicle Dynamics • MATLAB • Controls
timeline: August 2026 – Present
role: Vehicle Dynamics Active Controls Designer
description: Designing controllers to optimize FSAE race car performance
technologies:
- name: MATLAB/Simulink
  icon: bi-graph-up
- name: C++
  icon: bi-code-slash
- name: Teensy 4.0
  icon: bi-cpu
- name: Git
  icon: bi-git
image: /assets/images/VD_pid_graph.png
folder: project
in_main: true
excerpt: Working to create mechanical models for our 2026 and 2027 FSAE EV car (Cornell FSAE Racing)  I am actively
  researching controllers, simulating in MATLAB, as well as planning, testing, and tuning controllers on car. I
  am also working as a data analyst on the team to shift the team towards data-driven design.
status: Ongoing
platform: Teensy 4.0, MATLAB/Simulink
languages: C++, MATLAB
summary: 'Working to create mechanical models for our 2026 and 2027 FSAE EV car (Cornell FSAE Racing). I am actively
  researching controllers, simulating in MATLAB, as well as planning, testing, and tuning controllers on car. I
  am also working as a data analyst on the team to shift the team towards data-driven design.

  '
tags:
- MATLAB
- FSAE Testing
- PID Controllers
- Vehicle Modeling
overview: I develop the 2027 Cornell FSAE vehicle dynamics control pipeline in MATLAB/Simulink, including state
  estimation, vehicle modeling, and yaw-rate-based torque vectoring. On ARG26, I implemented and tuned embedded
  PI limiters for regenerative current and the 75 kW power limit.
contributions:
- text: Implemented PI powertrain limiters in C++ on Teensy 4.0 using pack-current and power feedback.
  id: limiters
- text: Integrated and tuned regenerative-current and 75 kW power limiters on ARG26.
  id: testing
- text: Developing MATLAB/Simulink state estimation and vehicle dynamics models for ARG27.
  id: modeling
- text: Developing yaw-rate-based torque vectoring with constrained wheel-torque allocation.
  id: torque-vectoring
journey:
- title: Vehicle Dynamics Research
  date: Summer 2026
  description: Studied vehicle dynamics and reviewed existing controllers with past designers.
  target: modeling
- title: ARG26 Embedded Limiters
  date: Integrated and tuned
  description: Implemented PI feedback and tuned current and power limiting on the car.
  target: limiters
- title: ARG27 Control Pipeline
  date: In development
  description: Building vehicle models, state estimation, and yaw-rate-based torque allocation.
  target: torque-vectoring
challenges:
- icon: bi-journal-text
  title: Steep Learning Curve
  problem: VD Controls is a very new role and thus there's not much past information or feedback to base off of.
  solution: Researched extensively on other team's VD controllers design and learned VD through textbooks and online
    courses over the summer. Talked to past VD designers (2025) about existing code base and controller state.
- icon: bi-people
  title: Fast-Paced Timeline
  problem: ARG26 Testing, ARG27 controller design and validation need to strictly follow a past-paced timeline to
    ensure on-time readiness for RTOS integration
  solution: Integrated manageable deadlines into design timeline. Dedicating specific work session for controller
    design and testing.
- icon: bi-search
  title: Teamwide VD knowledge gap
  problem: Team moving towards data-driven design. Need people to sort out previously uncalibrated data and make
    data available to other part designers.
  solution: Working on data analyst role to process, interpret, and document car data for more part designers to
    utilize when designing their part.
lessons: null
hero: /assets/images/VD_pid_graph.png
sections:
- title: Vehicle Dynamics Modeling
  id: modeling
  summary: State estimation and vehicle models for the 2027 control pipeline.
- title: Torque Vectoring
  id: torque-vectoring
  summary: Yaw-rate control and constrained wheel-torque allocation.
- title: Embedded Powertrain Limiters
  id: limiters
  summary: PI feedback in C++ on Teensy 4.0 for current and power limits.
- title: On-car Integration and Testing
  id: testing
  summary: Controller integration, tuning, and data-driven development.
---

<h2 id="modeling">Vehicle Dynamics Modeling</h2>

As a Vehicle Dynamics Active Controls Designer on Cornell FSAE’s Firmware subteam, I am developing and implementing the 2027 race car’s vehicle dynamics control pipeline in MATLAB/Simulink. The work encompasses state estimation, vehicle dynamics modeling, and control development. My earlier research included launch control, regenerative braking, power limiting, and torque vectoring; the current pipeline centers on vehicle modeling and yaw-rate-based torque vectoring.

<h2 id="torque-vectoring">Torque Vectoring</h2>

The 2027 pipeline includes yaw-rate-based torque vectoring with constrained wheel-torque allocation. This connects the vehicle-level yaw-control objective to the individual motor-torque commands while accounting for allocation constraints. This work is in development; it is distinct from the powertrain limiters already integrated and tuned on ARG26.

<h2 id="limiters">Embedded Powertrain Limiters</h2>

I implemented PI-based powertrain limiters in C++ on a Teensy 4.0 for ARG26. The controllers use pack-current and power feedback to constrain motor torque within regenerative-current and 75 kW power limits. The regenerative-current limiter uses pack-current error to dynamically reduce motor torque, and the power limiter integrates with the existing torque pipeline.

<a class="technical-image-link" href="{{ '/assets/images/VD_pid_graph.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img src="{{ '/assets/images/VD_pid_graph.png' | relative_url }}" alt="Vehicle dynamics controller development plot"></a>

<h2 id="testing">On-car Integration and Testing</h2>

I integrated and tuned the PI controllers on the physical car. My work also includes planning tests, tuning controller parameters, and processing vehicle data to support the team’s move toward data-driven design. ARG26 testing and ARG27 development run in parallel, with controller design and validation scheduled around firmware integration deadlines.

Because this is a new role with limited inherited documentation, I researched previous controller designs and discussed the existing codebase with past vehicle-dynamics designers. I am also working to process, interpret, and document previously uncalibrated vehicle data so other part designers can use it.
