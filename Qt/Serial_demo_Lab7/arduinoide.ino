
String inputLine;

void setup() {
  Serial.begin(115200);
  delay(300);
  Serial.println("ESP32 ready @115200");
  Serial.println("Send any text, ESP32 will echo it back.");
}

void loop() {
  while (Serial.available() > 0) {
    char ch = (char)Serial.read();
    if (ch == '\n' || ch == '\r') {
      if (inputLine.length() > 0) {
        Serial.print("ESP RX: ");
        Serial.println(inputLine);
        inputLine = "";
      }
    } else {
      inputLine += ch;
    }
  }
}
