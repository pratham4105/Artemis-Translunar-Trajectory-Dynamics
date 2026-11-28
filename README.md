# Artemis — Translunar Trajectory Dynamics

## Project Overview

This project investigates the orbital dynamics of an Artemis-inspired spacecraft traveling between Earth and the Moon using numerical simulations in MATLAB.

Three progressively developed models explore spacecraft motion in inertial and rotating reference frames, including the influence of Earth's gravity, lunar gravity, Coriolis acceleration, and centrifugal acceleration.

## Project Objectives

- Model a translunar injection trajectory.
- Develop spacecraft equations of motion in multiple reference frames.
- Calculate orbital parameters using classical orbital mechanics.
- Simulate spacecraft motion using numerical integration.
- Investigate the influence of lunar gravitational attraction.
- Determine the simulated closest approach to the Moon.

## Simulation Cases

### Case 1 — Inertial Reference Frame

Models spacecraft motion under Earth's gravitational influence in an Earth-centered inertial reference frame.

Orbital parameters and initial spacecraft velocity are calculated using the vis-viva equation.

### Case 2 — Rotating Reference Frame

Transforms spacecraft motion into an Earth–Moon rotating reference frame.

The governing equations incorporate Coriolis and centrifugal acceleration, allowing the spacecraft trajectory to be visualized relative to a stationary Moon.

### Case 3 — Earth and Moon Gravitational Influence

Expands the rotating-frame model by incorporating the Moon's gravitational attraction.

The simulation calculates spacecraft trajectory, spacecraft-to-Moon distance, and the closest sampled approach to the Moon.

## Simulation Parameters

| Parameter | Value |
|-----------|-------|
| Earth radius | 6,371 km |
| Moon radius | 1,737 km |
| Earth–Moon center-to-center distance | 384,400 km |
| Initial perigee altitude | 185 km |
| Nominal transfer apogee clearance beyond lunar surface | 6,500 km |
| Numerical solver | MATLAB ode45 |
| Relative tolerance | 1e-9 |

## Mathematical Concepts

- Keplerian orbital mechanics
- Vis-viva equation
- Central gravitational acceleration
- Inertial and rotating coordinate systems
- Coriolis acceleration
- Centrifugal acceleration
- Earth–Moon gravitational interaction
- Numerical trajectory propagation

## Repository Structure

- `Artemis_Project_Case1.m` — Inertial-frame simulation
- `Artemis_Project_Case2.m` — Rotating-frame simulation
- `Artemis_Project_Case3.m` — Earth–Moon gravity simulation

## How to Run

1. Download the MATLAB files.
2. Open the desired case in MATLAB.
3. Run the script to generate spacecraft trajectory plots and spacecraft-to-Moon distance histories.

Each case is self-contained and includes its own equations of motion.

## Engineering Skills Demonstrated

- Orbital mechanics
- Spacecraft dynamics
- Reference frame transformations
- Numerical integration
- Gravitational modeling
- MATLAB programming
- Scientific visualization

## Academic Context

Developed as part of AE 2220: Dynamics at the Georgia Institute of Technology.

This project represents a simplified educational trajectory model rather than an official NASA Artemis mission trajectory.

## Author

Pratham Thakkar  
Aerospace Engineering  
Georgia Institute of Technology
