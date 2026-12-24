# BUDDYs

A **robot swarm**, built with ESP32, using infrared and Ultra-Wideband (UWB)

<img src="media/pcb.png" width="500"> <img src="media/schematic.png" width="500">

> pcb and schematic, designed in KiCad

### Bearing
Each robot has a ring of 940nm infrared phototransistors around their perimeter, and a smaller ring of IR LEDs. By comparing the signal strength across the phototransistors, they can determine the approximate angle to the transmitting robot.

### Distance
The robots use Qorvo DWM3000 UWB modules for ranging.

## Movement
Robots use a 3 wheel drivetrain for smooth omnidirectional movement and rotation.

## Software
*Coming soon...*

# Instructions 

In the future, I'll have instructions on how to build and program a robot. In the meantime time if you're interested exploring the design, you can clone (`git clone https://github.com/dubbyy1/swarm`) or download this repo, and open `pcb/swarm.kicad_pro` in KiCad version 10.0 or higher!

# Status

The schematic and PCB are complete (hopefully). I'm currently writing the code for IR and ranging between two robots. I have an idea of how the communication is going to work (see [swarm-sim](https://github.com/dubbyy1/swarm-sim)), but it will likely change significantly once I have the real robots. The CAD model(s) will probably be finished in the next couple weeks while I'm waiting for the PCBs.

This is a mockup of what they'll look like *(imagine this but with way more aura)*:

<img src="media/3D_mockup.png" width="500">

> keep up with this project (and more) at [dubbyy.com/now](https://dubbyy.com/now)! :>
