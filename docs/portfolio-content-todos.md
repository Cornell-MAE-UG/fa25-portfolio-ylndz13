# Portfolio content priorities

These are evidence to gather or decisions to confirm, not claims to add before they are supported.

## FSAE controllers — highest impact

1. **Add an annotated control architecture diagram.** Show sensors → state estimation → vehicle model/reference yaw rate → yaw controller → constrained wheel-torque allocation → existing torque pipeline → motors. Identify your own blocks and distinguish ARG26's implemented limiters from ARG27 work in development. Include signal names, units, and update rates when confirmed.
2. **Turn the PI limiter into a complete case study.** Explain the original problem, measured current/power, sign conventions, setpoints, PI equation, output units, torque-command integration point, and controller priority when several limits are active. Describe saturation, anti-windup, filtering, and fault behavior only if actually implemented.
3. **Publish one annotated on-car result.** Plot time, requested/applied torque, measured pack current, current limit, measured power, and the 75 kW threshold. Mark controller activation. Compare matched runs with a baseline where available; document test conditions and vehicle configuration. Do not imply a causal improvement from unmatched runs.
4. **Report a small set of measured outcomes.** Examples: peak current/power exceedance, time above limit, settling time, steady-state error, and retained torque. Include number of runs and the definition of each metric. Add numbers only after extracting them from logs.
5. **Explain one tuning decision.** Show what changed between two gain/filter settings, why you made the change, and what the traces showed. Discuss the actual tradeoff between limit compliance, responsiveness, and oscillation.
6. **Document the ARG27 model and allocation problem.** List model assumptions and parameters, define coordinate frames and yaw-rate reference, and state allocation objectives and constraints. Include one simulation comparing reference and actual yaw rate, wheel torques, and active constraints. Label simulation separately from on-car evidence.
7. **Add a test/validation matrix.** Record cases actually tested, expected behavior, pass criteria, and results. Useful cases to investigate include noisy measurements, command changes, saturation, recovery, and invalid sensor inputs. Identify simulation, bench, and on-car results separately.
8. **Add a focused implementation excerpt.** A short, annotated snippet or pseudocode showing the controller update and torque integration is more useful than a large code dump. Include sample time, units, and relevant state. Use team-approved public material or a sanitized explanation.
9. **Keep an explicit status line.** State what is implemented and tuned on ARG26, what is simulated for ARG27, and what remains untested. Add a last-updated date when the content changes.

## Across the portfolio

- **Add a 20–40 second hexapod demonstration.** Show walking, the dashboard, and perception with captions explaining what is running live.
- **Show hexapod PCB validation evidence.** Include load-test conditions, current/voltage traces, temperature measurements, and what the automated tests check. Clarify the evidence behind the 16+ A continuous-current claim.
- **Audit the older hexapod electrical calculations and schematic explanations.** Confirm the documented 5.5 V-to-5 V supply method, converter specifications, trace-sizing assumptions, and foot-trajectory equation against the built hardware and current code. Preserve design history while distinguishing it from the current implementation.
- **Add a dashboard before/after integration figure.** Annotate the unmodeled monocoque fillet, PCB inclination, gasket stackup, and jig locations. Distinguish a waterproofing design target from any test or certification actually achieved.
- **Add one publication-quality turbulence result.** Label axes and units, state test conditions/sample duration, and show uncertainty or convergence evidence. Explain what the result establishes and its limitations.
- **Confirm FIRST Robotics details.** The source files disagree on team number and mix 2023/2024 descriptions. Confirm the correct team, season, personal role, and milestone dates.
- **Confirm milestone dates.** Some copied dates were inconsistent with project timelines; those unsupported dates are now omitted rather than guessed.
- **Consider a LISC project page once you can share sufficient evidence.** The newest resume includes UART decoding/calibration and UDP-to-Unreal integration, but there is no dedicated case study. Add a pipeline diagram and a permitted demonstration when ready.
- **Caption the strongest images.** State what the recruiter should notice and which decisions or results the image supports. Replace generic screenshots with annotated figures where possible.
