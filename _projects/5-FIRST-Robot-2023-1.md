---
layout: project
title: FIRST Robotics
subtitle: Robotics • Embedded Systems • Custom Electronics
timeline: September 2020 - May 2024
description: Building an FRC robot
technologies:
- icon: bi-box
  name: Onshape
  description: Mechanical CAD
- icon: bi-layers
  name: 3D Printing
  description: PLA structural components
- icon: bi-gear
  name: CNC Milling
  description: Aluminum and polycarbonate fastening plates
image: /assets/images/Competition Robot CAD.png
role: Design Lead + Offseason Instructor
folder: project
excerpt: In 2023, I oversaw the design of my high school's FIRST robotics team 3655 Gone Fishin'.
status: Completed
hero: /assets/images/Competition Robot CAD.png
in_main: true
summary: 'In 2023, I oversaw the design of my high school''s FIRST robotics team 3655 Gone Fishin''.

  '
tags:
- FRC Robot Design
- OnShape CAD
- CNC Milling
- Filling knowledge gaps
overview: Through FIRST Robotics, I developed competition-robot CAD, manufactured parts on a CNC mill, and taught
  teammates CAD and machining. Offseason swerve-drive prototyping and complete robot design exercises helped me
  evaluate manufacturability and transfer knowledge to new members.
contributions:
- text: Designed competition-robot mechanisms and packaging within a four-week design window.
  id: mechanical
- text: Collaborated with manufacturing leads and faculty advisors on manufacturable CAD.
  id: mechanical
- text: Prototyped a swerve drivetrain with printed gears and CNC-machined mounting plates.
  id: manufacturing
- text: Organized offseason CAD and CNC training for new members.
  id: training
journey:
- title: Learning CAD
  image: /assets/images/robot_2022_cropped.jpg
  description: Built foundational CAD and machining skills.
  date: March 2021
  target: training
- title: Swerve Drivetrain Prototyping
  image: /assets/images/swerve_drive_module.png
  description: Explored printed gears and CNC module plates.
  date: May 2022
  target: manufacturing
- title: Offseason Training
  image: /assets/images/cnc_machine.JPG
  description: Taught CAD and manufacturing to new members.
  date: May 2023
  target: training
- title: 2024 Robot CAD
  image: /assets/images/Competition Robot CAD.png
  description: Packaged intake, shooter, and endgame mechanisms.
  date: Jan 2024
  target: mechanical
- title: 2024 Competition On Field
  image: /assets/images/Robot at Competition.JPG
  description: Assembled and competed with the team’s robot.
  date: March 2024
  target: mechanical
challenges:
- icon: bi-journal-text
  title: Knowledge Gap
  problem: COVID left the team without experienced members
  solution: Documented learned knowledge through offseason projects. Started offseason training tradition on the
    team to gather and explore more designs
- icon: bi-people
  title: Integration
  problem: Need to integrate CAD with the manufacturing process for CAD
  solution: Worked with the manufacture leads to increase robot's manufacturability
- icon: bi-search
  title: Knowledge Transfer
  problem: Need to pass CAD skills onto newer members
  solution: Organized training sessions to teach new members CAD
lessons:
- Manufacturing capability should guide design decisions.
- Offseason prototypes expose risk before competition deadlines.
- Documenting and teaching skills helps the team retain knowledge.
sections:
- title: Competition Robot Mechanical Design
  id: mechanical
  summary: Ground intake, shooter, climber packaging, and low center of gravity.
- title: Swerve Drivetrain Manufacturing
  id: manufacturing
  summary: Printed gears, CNC mounting plates, and the choice of commercial modules.
- title: CAD and Team Training
  id: training
  summary: A 40-hour robot design exercise, CNC setup, and knowledge transfer.
---


<h2 id="mechanical">Competition Robot Mechanical Design</h2>

In 2023, I oversaw the design of my high school's FIRST robotics team 3655 Gone Fishin'.

I worked closely with the mentors to design a robot that is feasible to build in our team's capabilities in CAD and faciliated with the manufacturing and assembly of the robot.


<a class="technical-image-link" href="{{ '/assets/images/Robot at Competition.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="Robot at Competition" loading="lazy" src="{{ '/assets/images/Robot at Competition.JPG' | relative_url }}"
     style="display: block; width: 80%; margin: 0rem auto;"></a>

The 2024 robot is composed of a ground intake, where the swerve drive can drive over the game piece (the "notes") and pick them up from the ground. The intake feeds the game piece into the shooter, and the motors attached on the shooter launches the game piece when the robot is ready to shoot. I also included space to mount the climbers onto the robot for the endgame, where the robot needs to cling onto a piece horizontal chain and hang in the air to score points.

Features:
- The low center of gravity on this robot made it much easier for our driver to develope more aggressive playing style.
- Most metal plates on the robot were CNC machined,


<h2 id="manufacturing">Swerve Drivetrain Manufacturing</h2>

3D printing of Nylon Carbon Fiber gears: (did not turn out too great, a lot of wear as actual gears)
<a class="technical-image-link" href="{{ '/assets/images/3dprinted_gears.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="3dprinted gears" loading="lazy" src="{{ '/assets/images/3dprinted_gears.JPG' | relative_url }}"
     style="display: block; width: 80%; margin: 0rem auto;"></a>

CNC machining the mounting plates for the swerve drive
<div class = "two-images">
<a class="technical-image-link" href="{{ '/assets/images/cnc_machine.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="cnc machine" loading="lazy" src="{{ '/assets/images/cnc_machine.JPG' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
<a class="technical-image-link" href="{{ '/assets/images/cnc-ed_plate.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="cnc ed plate" loading="lazy" src="{{ '/assets/images/cnc-ed_plate.JPG' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
</div>

Why did the team end up using COTS (Commercial Off The Shelf) swerve drives?
- General lack of machining experience on the team
- Gears would need to be bought anyways
- Lack of experience slows down building cycle, want to have reliable system working early

Why was I working on the switch to swerve drive?
- Much faster in speed
- Much more mobile --- can translate in any direction, and can rotate while translating
- Opens up for more strategies like defense during matches

<div class = "two-images">
<a class="technical-image-link" href="{{ '/assets/images/tank_drive.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="tank drive" loading="lazy" src="{{ '/assets/images/tank_drive.JPG' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
<a class="technical-image-link" href="{{ '/assets/images/swerve_assemble.JPG' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="swerve assemble" loading="lazy" src="{{ '/assets/images/swerve_assemble.JPG' | relative_url }}"
     style="display: block; width: 100%; margin: 0rem auto;"></a>
</div>
<figcaption>Tank drive (left image) and my offseason swerve drive partial assembly (right)</figcaption>



<h2 id="training">CAD and Team Training</h2>
I designed a robot based on the 2022 prompt in CAD in 40 hours to learn about how to most efficiently design, what details to include, what not to, and I learned about the design choices made by the experienced FRC teams in hopes that I could prepare for the next design season.

<a class="technical-image-link" href="{{ '/assets/images/2022 Prompt CAD Practice.png' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="2022 Prompt CAD Practice" loading="lazy" src="{{ '/assets/images/2022 Prompt CAD Practice.png' | relative_url }}"
     style="display: block; width: 80%; margin: 0rem auto;"></a>


In the 2021-2022 season, I worked on machining (the team's first year ever to have a CNC machine). setting up the CNC machine and the CAM extension in SolidWorks with an alumni.

<a class="technical-image-link" href="{{ '/assets/images/machining.jpg' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="machining" loading="lazy" src="{{ '/assets/images/machining.jpg' | relative_url }}"
     style="display: block; width: 60%; margin: 0rem auto;"></a>

Robot with CNC-ed mounting plates I designed and machined at an alumni event:

<a class="technical-image-link" href="{{ '/assets/images/robot_2022.jpg' | relative_url }}" target="_blank" rel="noopener" aria-label="Open full-size technical image"><img alt="robot 2022" loading="lazy" src="{{ '/assets/images/robot_2022.jpg' | relative_url }}"
     style="display: block; width: 60%; margin: 0rem auto;"></a>


I organized offseason training to transfer CAD and CNC manufacturing skills to new members after COVID disrupted the team’s continuity. I worked with manufacturing leads and faculty advisors to keep the competition design feasible within the team’s capabilities and a four-week design window.
