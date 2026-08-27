import processing.serial.*;

Serial myPort;

float angle = 0;
float distance = 0;

void setup() {
  size(900, 600);

  // Check your COM port in the Processing console
  println(Serial.list());

  // CHANGE THIS NUMBER if required
  myPort = new Serial(this, Serial.list()[0], 9600);

  myPort.bufferUntil('\n');

  smooth();
}

void draw() {
  background(0);

  translate(width/2, height-50);

  // Radar circles
  stroke(0, 255, 0);
  strokeWeight(2);
  noFill();

  arc(0, 0, 500, 500, PI, TWO_PI);
  arc(0, 0, 375, 375, PI, TWO_PI);
  arc(0, 0, 250, 250, PI, TWO_PI);
  arc(0, 0, 125, 125, PI, TWO_PI);

  // Radar lines
  line(-250, 0, 250, 0);
  line(0, 0, -177, -177);
  line(0, 0, 0, -250);
  line(0, 0, 177, -177);

  // Scanning line
  float x = 250 * cos(radians(angle));
  float y = -250 * sin(radians(angle));

  stroke(0, 255, 0);
  line(0, 0, x, y);

  // Object detection
  if (distance > 0 && distance < 100) {

    float d = map(distance, 0, 100, 0, 250);

    float objectX = d * cos(radians(angle));
    float objectY = -d * sin(radians(angle));

    fill(255, 0, 0);
    noStroke();
    ellipse(objectX, objectY, 15, 15);
  }

  // Information
  resetMatrix();

  fill(0, 255, 0);
  textSize(20);

  text("MINI ULTRASONIC RADAR", 20, 30);
  text("Angle: " + nf(angle, 0, 0) + "°", 20, 60);
  text("Distance: " + nf(distance, 0, 1) + " cm", 20, 90);
}

void serialEvent(Serial myPort) {

  String data = myPort.readStringUntil('\n');

  if (data != null) {

    data = trim(data);

    String[] values = split(data, ',');

    if (values.length == 2) {

      angle = float(values[0]);
      distance = float(values[1]);
    }
  }
}