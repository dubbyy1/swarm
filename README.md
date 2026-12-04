# Buddys
A decentralised robot swarm using IR and UWB.

## Positioning

Each robot keeps a local map of the swarm and moves relative to its neighbours. The relative positions are found by combining the angle and distance.

### Bearing
Each robot has a ring of Infrared phototransistors around their perimeter, and a smaller ring of IR LEDs. By comparing the received signal strength across the phototransistors, they can determine the angle to the transmitting robot.

### Distance
Each robot uses a DWM3000 module for UWB ranging.

## Movement

The robots move with a 3 wheel omnidirectional drivetrain

## Communication

> WORK IN PROGRESS

All communication is done peer to peer over UWB and WiFi.
