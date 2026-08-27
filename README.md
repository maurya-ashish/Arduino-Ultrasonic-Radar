# Arduino Ultrasonic Radar

A mini radar system built using an Arduino, HC-SR04 ultrasonic sensor, and servo motor. The system scans the surrounding area by rotating the ultrasonic sensor and displays detected objects and objects distance 

## Project Overview

This project demonstrates a simple radar-like object detection system using ultrasonic sensing.

The HC-SR04 ultrasonic sensor is mounted on a servo motor. The servo rotates the sensor from 0° to 180° and back. At each angle, the Arduino measures the distance of an object and sends the angle and distance data to a computer through serial communication.

Processing receives this data and converts it into a real-time radar visualization.

## Features

* 180° scanning
* Real-time object distance measurement
* HC-SR04 ultrasonic sensor
* Servo-controlled scanning
* Serial communication between Arduino and computer
* Real-time radar visualization using Processing
* Object detection displayed on the radar screen

## Components Required

| Component                 |    Quantity |
| ------------------------- | ----------: |
| Arduino Uno               |           1 |
| HC-SR04 Ultrasonic Sensor |           1 |
| SG90 Servo Motor          |           1 |
| Breadboard                |           1 |
| Jumper Wires              | As required |
| USB Cable                 |           1 |

## Circuit Connections

### HC-SR04

| HC-SR04 Pin | Arduino Uno |
| ----------- | ----------- |
| VCC         | 5V          |
| GND         | GND         |
| TRIG        | D10         |
| ECHO        | D11         |

### Servo Motor

| Servo Wire | Arduino Uno |
| ---------- | ----------- |
| Signal     | D9          |
| VCC        | 5V          |
| GND        | GND         |

See the circuit diagram in the `circuit` folder.

## Project Structure

```text
Arduino-Ultrasonic-Radar/
│
├── arduino/
│   └── radar/
│       └── radar.ino
│
├── processing/
│   └── radar.pde
│
├── circuit/
│   └── Wiring photo.png
│
├── images/
│   ├── Prototype photo_1.jpg
│   ├── Prototype photo_2.jpg
│   └── Prototype photo_3.jpg
│
└── demo/
    └── demo_video.mp4
```

## How It Works

1. The servo motor rotates the HC-SR04 ultrasonic sensor.
2. The sensor sends an ultrasonic pulse.
3. The HC-SR04 measures the time taken for the echo to return.
4. Arduino calculates the distance of the detected object.
5. Arduino sends the angle and distance through serial communication.
6. Processing receives the serial data.
7. Processing displays the detected object on a radar-style interface.

The Arduino sends data in the following format:

```text
angle,distance
```

Example:

```text
90,35
```

This means an object was detected at approximately 90° and 35 cm.

## Software Used

* Arduino IDE
* Processing
* Arduino `Servo` library

## Running the Project

### 1. Arduino

Open:

```text
arduino/radar/radar.ino
```

Upload the code to the Arduino Uno.

### 2. Processing

Open:

```text
processing/radar.pde
```

Connect the Arduino to the computer using USB.

Check the available serial ports in Processing:

```java
println(Serial.list());
```

If necessary, change:

```java
Serial.list()[0]
```

to the correct Arduino COM port.

Make sure the baud rate is:

```text
9600
```

Then run the Processing sketch.

## Prototype

The prototype photographs are available in the `images` folder.

## Demo

A demonstration video is available in the `demo` folder.

## Future Improvements

* Increase detection range
* Improve radar visualization
* Add multiple object tracking
* Add a larger scanning angle
* Improve measurement accuracy
* Add wireless communication
* Develop a standalone display
* Add automatic object alerts

## Author

## Author

**Ashish Kumar**

Arduino and embedded systems project developed for learning and experimentation.

## License

This project is available for educational and learning purposes.
