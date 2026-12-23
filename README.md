# BUDDYs

A **robot swarm**, built with ESP32, using infrared and Ultra-Wideband (UWB)

<img src="media/pcb.png" width="500"> <img src="media/schematic.png" width="500">

### Bearing
Each robot has a ring of 940nm infrared phototransistors around their perimeter, and a smaller ring of IR LEDs. By comparing the signal strength across the phototransistors, they can determine the approximate angle to the transmitting robot.

### Distance
The robots use DWM3000 UWB modules for ranging.

## Movement
Robots use a 3 wheel drivetrain for smooth omnidirectional movement and rotation.

## Software
*Coming soon...*

# Status

The schematic and PCB are complete (hopefully). I'm currently writing the code for IR and ranging between two robots. I have an idea of how the communication is going to work (see [swarm-sim](https://github.com/dubbyy1/swarm-sim)), but it will likely change significantally once I have the real robots.

This is an old mockup of what they'll look like, but the final design will be much better:

<img src="media/3D_mockup.png" width="500">

> keep up with this project (and more) at [dubbyy.com/now](https://dubbyy.com/now)! :>
