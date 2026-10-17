---
layout: project
title: FSAE Dashboard Mechanical
subtitle: Inventor, Harness Design, 3D printing
timeline: August 2025 – July 2026
description: Integrating the Dashboard PCB to the rest of the 2026 EV car
technologies:
- icon: bi-box
  name: Autodesk Inventor CAD
  description: Mechanical CAD
- icon: bi-layers
  name: 3D Printing
  description: PLA structural components
- icon: bi-gear
  name: RapidHarness
  description: Harness planning routing
- icon: bi-gear
  name: Altium 365
  description: Harness planning schematic
- icon: bi-code-slash
  name: C++
  description: Adding State of Charge to display
image: /assets/images/dash_dashboard.JPG
role: Powertrain Peripherals Part Designer
folder: project
excerpt: I designed the dashboard on our 2026 FSAE EV car.
status: Completed
platform: Autodesk Inventor, RapidHarness, Altium 365
languages: C++
hero: /assets/images/dash_dashboard.JPG
in_main: true
summary: 'I designed the dashboard on our 2026 FSAE EV car.

  '
tags:
- Electromechanical Integration
- Inventor CAD
- RapidHarness
- Jig Design
- Communication
overview: The purpose of the dashboard is to display crucial information to the driver and people working on the
  car. The purpose of the dashboard on the 2026 car is to house the Dash PCB & screen, providing necessary electrical
  connections and a waterproof enclosure. In addition, Dash Mechanical displays drive-critical faults to drivers
  and holds the Estops & startup button. My part works closely around other parts, such as the dashboard screen
  and PCB, the monocoque (body of the car), and the low voltage harness. I also designed the mounting structure
  for the roll hoop estops this year.
contributions:
- text: Designed and fabricated a compact 3D-printed dashboard around PCB, monocoque, and steering-column constraints.
  id: mechanical
- text: Iterated wall thickness, fasteners, and gasket interfaces for packaging and rain-test requirements.
  id: mechanical
- text: Designed, routed, and manufactured the RapidHarness wiring harness for display, debugging, and fault information.
  id: electrical
- text: Designed and fabricated drilling and welding jigs to locate dashboard mounts and align 4130 E-stop tabs.
  id: manufacturing
journey:
- title: Designing in CAD
  image: /assets/images/dash_assembly.png
  description: Initial mechanical concept.
  date: October 2025
  target: mechanical
- title: Harness Planning
  image: /assets/images/dash_rapidharness_schematic.png
  description: Planned connector wiring and routing in RapidHarness.
  date: November 2025
  target: electrical
- title: Harness Manufacturing
  image: /assets/images/dash_harness_real.JPG
  description: Built and protected the dashboard harness.
  date: January 2026
  target: electrical
- title: PCB Integration
  image: /assets/images/dash_board_integration.JPG
  description: Resolved enclosure and PCB fit within the monocoque.
  date: March 2026
  target: integration
- title: Dashboard on Car
  image: /assets/images/dash_mounted.JPG
  description: Integrated complete system.
  target: integration
challenges:
- icon: bi-journal-text
  title: Learning a New Technical Environment
  problem: Getting up to speed with tools on the team
  solution: Actively seeking help and asking questions to more experienced members
- icon: bi-people
  title: Resolving a CAD-to-Manufacturing Mismatch
  problem: The CAD of the monocoque was missing a fillet behind the dashboard panel the actual manufactured monocoque
    had
  solution: Revised PCB enclosure design by slanting the board and avoiding interference with the fillet to accommodate
    the change
- icon: bi-search
  title: Designing Under Evolving Requirements
  problem: The dashboard enclosure requirements changed throughout the fall as surrounding vehicle components and
    packaging constraints were finalized, requiring repeated updates to the design.
  solution: Maintained an adaptable design process by incorporating feedback quickly, tracking changing constraints,
    and revising the enclosure as vehicle-level requirements became clearer.
lessons:
- Early planning and over-communication prevent many later integration problems.
- Unexpected integration issues will occur, so leave enough time to troubleshoot.
- Take ownership of your work from cradle to grave by actively learning new tools and seeking help when needed.
sections:
- title: Project Background
  id: background
  summary: Driver information, fault indicators, and vehicle packaging requirements.
- title: Mechanical Enclosure
  id: mechanical
  summary: Screen and PCB packaging, fasteners, and three gasket interfaces.
- title: Vehicle Integration
  id: integration
  summary: Monocoque interfaces, heat-set inserts, and assembly constraints.
- title: E-stop Mounts and Manufacturing
  id: manufacturing
  summary: 4130 steel mounting tabs and locating jigs.
- title: Electrical Harnessing
  id: electrical
  summary: RapidHarness schematics, routing, fabrication, and wire protection.
- title: Component Selection
  id: components
  summary: Startup-button durability and waterproofing requirements.
---


<h2 id="background">Project Background</h2>

- Integration
- Designed in CAD
- Communication with other subteams --- Ergonomics, Monocoque, Firmware
- Improved on past years' designs
- Planned & manufactured dash harness using on RapidHarness
- Created jigs for drilling into the monocoque
- 3D printed waterproof enclosures to integrate dashboard screen & PCB

The purpose of the dashboard is to display crucial information to the driver and people working on the car. The purpose of the dashboard on the 2026 car is to house the Dash PCB & screen, providing necessary electrical connections and a waterproof enclosure. In addition, Dash Mechanical displays drive-critical faults to drivers and holds the Estops & startup button. My part works closely around other parts, such as the dashboard screen and PCB, the monocoque (body of the car), and the low voltage harness. I also designed the mounting structure for the roll hoop estops this year.

<h2 id="mechanical">Mechanical Enclosure</h2>
<a class="technical-image-link" href="{{ '/assets/images/dash_enclosure_stackup.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash enclosure stackup" loading="lazy" src="{{ '/assets/images/dash_enclosure_stackup.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>

The Dash enclosure is split into two parts: the screen lid and the PCB enclosure. The entirety of the enclosure is secured through four flathead M3 bolts. The design choice behind using flathead M3 bolts is to maintain the flat aesthetic of the screen lid of the enclosure.

The waterproofing is achieved by countersinking the screen lid and using gaskets at the enclosure’s interfaces with the screen and the monocoque. The enclosure needs to achieve the NEMA class 6 water intrusion standard. There are three gaskets currently in this version of the enclosure:

1. A gasket between the screen lid and the screen
2. A gasket between the screen lid and the monocoque
3. A gasket between the PCB enclosure and the monocoque.


<h2 id="integration">Vehicle Integration</h2>

<div class = "two-images">
<a class="technical-image-link" href="{{ '/assets/images/dash_integration_monocoque.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash integration monocoque" loading="lazy" src="{{ '/assets/images/dash_integration_monocoque.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
<a class="technical-image-link" href="{{ '/assets/images/dash_integration_pcb.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash integration pcb" loading="lazy" src="{{ '/assets/images/dash_integration_pcb.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
</div>

The screen lid sandwiches the monocoque’s dashboard panel in the middle with the PCB enclosure. 4x M3 35mm flat head hex key bolts are used to connect to the heat-set inserts on the PCB enclosure. A gasket goes on either side of the dashboard panel for waterproofing purposes. Precision is needed for heat-set inserts so the bolt and insert threads align during installation. The fault lights and the startup button will be bonded to the monocoque after the holes for the fault lights are drilled.

During vehicle integration, an unmodeled fillet behind the manufactured monocoque’s dashboard panel interfered with the enclosure. I revised the enclosure by slanting the PCB to clear the fillet.

<h2 id="manufacturing">E-stop Mounts and Manufacturing</h2>
<div class = "two-images">
<a class="technical-image-link" href="{{ '/assets/images/dash_estop_integration.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash estop integration" loading="lazy" src="{{ '/assets/images/dash_estop_integration.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
<a class="technical-image-link" href="{{ '/assets/images/dash_estop_jig_on_car.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash estop jig on car" loading="lazy" src="{{ '/assets/images/dash_estop_jig_on_car.JPG' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
</div>
<figcaption>Estop mount on the car (right: after welded on car using jig)</figcaption>


The roll-hoop E-stop mounting plates locate the switches on the car. I designed and fabricated welding jigs to align the tabs during installation. The mounting plates are 0.125-inch-thick 4130 steel plates.

<h2 id="electrical">Electrical Harnessing</h2>

The harnessing connections underwent a series of changes throughout the design season as sensors were adjusted.

<a class="technical-image-link" href="{{ '/assets/images/dash_harness_from_altium.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash harness from altium" loading="lazy" src="{{ '/assets/images/dash_harness_from_altium.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>

<a class="technical-image-link" href="{{ '/assets/images/dash_rapidharness_schematic.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash rapidharness schematic" loading="lazy" src="{{ '/assets/images/dash_rapidharness_schematic.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>

<div class = "two-images">
<a class="technical-image-link" href="{{ '/assets/images/dash_rapidharness_page1.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash rapidharness page1" loading="lazy" src="{{ '/assets/images/dash_rapidharness_page1.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
<a class="technical-image-link" href="{{ '/assets/images/dash_rapidharness_page2.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash rapidharness page2" loading="lazy" src="{{ '/assets/images/dash_rapidharness_page2.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
 </div>
The harnessing connections to the fault lights and buttons were designed in RapidHarness and manufactured by me based on the dimensions in RapidHarness.

<a class="technical-image-link" href="{{ '/assets/images/dash_harness_real.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash harness real" loading="lazy" src="{{ '/assets/images/dash_harness_real.JPG' | relative_url }}"
     style="display: block; width: 80%; margin: 0rem auto;"></a>

This is a photo of the dashboard harness after I manufactured it. The wires are bundled, wrapped in black overwraps, and taped with Scotch 69 tape to protect the wires from accidental damage.


<h2 id="components">Component Selection</h2>

<a class="technical-image-link" href="{{ '/assets/images/dash_components.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="dash components" loading="lazy" src="{{ '/assets/images/dash_components.png' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>

Some more thought went behind the selection for the button, as according to last year, the startup button got jammed after someone pressed it too hard, so this year I looked for IK10 (maximum spring force rating) in addition to the waterproof rating.
