#include <Arduino.h>

// ============================================================
// ESP32-C3 SUPER MINI - PIN MAP THEO SƠ ĐỒ MẠCH MỚI
// ============================================================
//
// Nút nhấn đấu kiểu:
// GPIO --- nút nhấn --- GND
// Dùng INPUT_PULLUP
//
// Biến trở:
// 1 chân ngoài -> 3V3
// 1 chân ngoài -> GND
// chân giữa    -> GPIO ADC
//
// LED:
// GPIO -> điện trở -> LED -> GND
// ============================================================

// Nút vật lý Cluster
#define RIGHT_BUTTON_PIN    10   // LRight  -> GPIO10
#define LEFT_BUTTON_PIN     20   // LLeft   -> GPIO20
#define HAZARD_BUTTON_PIN   5    // Hazard  -> GPIO5
#define MODE_BUTTON_PIN     21   // Mode    -> GPIO21

// Nút vật lý HMI
#define CALL_BUTTON_PIN     6    // Calling -> GPIO6
#define MESSAGE_BUTTON_PIN  7    // Mess    -> GPIO7

// Biến trở điều khiển đồng hồ
#define TACHO_PIN           3    // RPM     -> GPIO3
#define SPEED_PIN           4    // Speed   -> GPIO4

// LED nhận dữ liệu ngược từ Qt
#define RIGHT_LED_PIN       0    // LedRight -> GPIO0
#define LEFT_LED_PIN        1    // LedLeft  -> GPIO1
#define CALL_LED_PIN        2    // LedCal   -> GPIO2

bool rightTurnState = false;
bool leftTurnState = false;
bool hazardState = false;

// 0 = NORMAL, 1 = AUTO, 2 = SPORT
int driveMode = 0;

bool lastRightReading = HIGH;
bool lastLeftReading = HIGH;
bool lastHazardReading = HIGH;
bool lastModeReading = HIGH;

bool lastCallReading = HIGH;
bool lastMessageReading = HIGH;

bool stableRightState = HIGH;
bool stableLeftState = HIGH;
bool stableHazardState = HIGH;
bool stableModeState = HIGH;

bool stableCallState = HIGH;
bool stableMessageState = HIGH;

unsigned long lastRightDebounceTime = 0;
unsigned long lastLeftDebounceTime = 0;
unsigned long lastHazardDebounceTime = 0;
unsigned long lastModeDebounceTime = 0;

unsigned long lastCallDebounceTime = 0;
unsigned long lastMessageDebounceTime = 0;

const unsigned long debounceDelay = 80;

unsigned long lastSendTime = 0;
const unsigned long sendInterval = 100;

// ============================================================
// Event gửi 1 lần lên Qt.
// CALL=1 hoặc MSG=1 chỉ gửi đúng 1 lần sau khi bấm nút.
// ============================================================
bool callRequestEvent = false;
bool messageRequestEvent = false;

// ============================================================
// Trạng thái LED do Qt gửi ngược về ESP32-C3
// Qt gửi:
// OUT:L=1,R=0,H=0,M=1,CLED=1
//
// L    = trạng thái xi nhan trái trên Cluster
// R    = trạng thái xi nhan phải trên Cluster
// H    = trạng thái hazard trên Cluster
// M    = chế độ lái từ HMI/Qt gửi xuống:
//        0 NORMAL, 1 AUTO, 2 SPORT
// CLED = trạng thái cuộc gọi đang nghe trên HMI
// ============================================================
bool qtLeftLedState = false;
bool qtRightLedState = false;
bool qtHazardLedState = false;
bool qtCallLedState = false;

unsigned long lastBlinkTime = 0;
const unsigned long blinkInterval = 500;
bool ledBlinkState = true;

String qtSerialBuffer = "";

// ============================================================
// Lọc mượt biến trở để kim đồng hồ không bị nhảy liên tục
// ============================================================
float tachoFiltered = 0;
float speedFiltered = 0;

const float filterAlpha = 0.12;
const int adcDeadband = 25;

// ============================================================
// MỚI SỬA:
// Hiệu chỉnh ngưỡng ADC để kim có thể về đúng 0 và lên đúng max.
// Vì biến trở/ADC thường không đọc đúng 0 hoặc 4095 tuyệt đối.
//
// Nếu xoay hết về 0 mà kim chưa về 0:
// tăng MIN lên 200 hoặc 250.
//
// Nếu xoay hết lên max mà kim chưa lên max:
// giảm MAX xuống 3800 hoặc 3700.
// ============================================================
const int TACHO_ADC_MIN = 180;
const int TACHO_ADC_MAX = 3850;

const int SPEED_ADC_MIN = 180;
const int SPEED_ADC_MAX = 3850;

int lastTachoSend = -1;
int lastSpeedSend = -1;

int normalizeAdcValue(int value, int minValue, int maxValue) {
    if (value <= minValue) {
        return 0;
    }

    if (value >= maxValue) {
        return 4095;
    }

    long mappedValue = map(value, minValue, maxValue, 0, 4095);

    if (mappedValue < 0) {
        mappedValue = 0;
    }

    if (mappedValue > 4095) {
        mappedValue = 4095;
    }

    return (int)mappedValue;
}

int applyAdcDeadband(int value, int lastValue) {
    // ============================================================
    // MỚI SỬA:
    // Cho phép giá trị về hẳn 0 và lên hẳn 4095.
    // Không để deadband giữ lại ở gần 0 hoặc gần max.
    // ============================================================
    if (value == 0 || value == 4095) {
        return value;
    }

    if (lastValue >= 0 && abs(value - lastValue) < adcDeadband) {
        return lastValue;
    }

    return value;
}

int readAnalogSmooth(int pin) {
    long sum = 0;

    for (int i = 0; i < 20; i++) {
        sum += analogRead(pin);
        delayMicroseconds(300);
    }

    return sum / 20;
}

// ============================================================
// Hàm xử lý nút nhấn có chống dội
// INPUT_PULLUP:
// Không nhấn = HIGH
// Nhấn       = LOW
// ============================================================
bool isButtonPressedOnce(bool reading,
                         bool &lastReading,
                         bool &stableState,
                         unsigned long &lastDebounceTime)
{
    if (reading != lastReading) {
        lastDebounceTime = millis();
    }

    bool pressed = false;

    if ((millis() - lastDebounceTime) > debounceDelay) {
        if (reading != stableState) {
            stableState = reading;

            if (stableState == LOW) {
                pressed = true;
            }
        }
    }

    lastReading = reading;
    return pressed;
}

// ============================================================
// Xử lý 1 token dạng KEY=VALUE trong lệnh Qt gửi xuống.
// Ví dụ:
// L=1
// R=0
// H=0
// M=2
// CLED=1
// ============================================================
void processQtToken(String token) {
    token.trim();

    int equalIndex = token.indexOf('=');
    if (equalIndex <= 0) {
        return;
    }

    String key = token.substring(0, equalIndex);
    String value = token.substring(equalIndex + 1);

    key.trim();
    value.trim();

    int number = value.toInt();

    if (key == "L") {
        qtLeftLedState = (number == 1);
    } else if (key == "R") {
        qtRightLedState = (number == 1);
    } else if (key == "H") {
        qtHazardLedState = (number == 1);
    } else if (key == "M") {
        // ========================================================
        // HMI chọn trực tiếp mode nào thì Qt gửi mode đó xuống.
        // ESP32-C3 nhận M và gán thẳng driveMode.
        //
        // Khác với nút vật lý:
        // Nút vật lý Mode vẫn đổi tuần tự ở phần loop().
        // ========================================================
        if (number >= 0 && number <= 2) {
            driveMode = number;
        }
    } else if (key == "CLED") {
        qtCallLedState = (number == 1);
    }
}

// ============================================================
// Qt gửi xuống ESP32-C3 dạng:
// OUT:L=1,R=0,H=0,M=1,CLED=1
//
// L    = trạng thái xi nhan trái trên Cluster
// R    = trạng thái xi nhan phải trên Cluster
// H    = trạng thái hazard trên Cluster
// M    = chế độ lái từ HMI: 0 NORMAL, 1 AUTO, 2 SPORT
// CLED = trạng thái cuộc gọi đang nghe trên HMI
// ============================================================
void processQtCommand(String line) {
    line.trim();

    if (!line.startsWith("OUT:")) {
        return;
    }

    line.remove(0, 4);

    int startIndex = 0;

    while (true) {
        int commaIndex = line.indexOf(',', startIndex);

        if (commaIndex == -1) {
            String token = line.substring(startIndex);
            processQtToken(token);
            break;
        }

        String token = line.substring(startIndex, commaIndex);
        processQtToken(token);

        startIndex = commaIndex + 1;
    }
}

// ============================================================
// Đọc dữ liệu Qt gửi ngược xuống ESP32-C3.
// Không dùng delay để tránh làm chậm chương trình.
// ============================================================
void readQtSerialCommands() {
    while (Serial.available() > 0) {
        char c = Serial.read();

        if (c == '\n') {
            processQtCommand(qtSerialBuffer);
            qtSerialBuffer = "";
        } else if (c != '\r') {
            qtSerialBuffer += c;

            if (qtSerialBuffer.length() > 120) {
                qtSerialBuffer = "";
            }
        }
    }
}

// ============================================================
// Cập nhật LED phần cứng theo trạng thái Qt gửi xuống.
// Xi nhan trái/phải/hazard sẽ nháy giống Cluster.
// LED cuộc gọi sáng khi đang nghe máy, tắt khi kết thúc.
// ============================================================
void updateHardwareLeds() {
    if (millis() - lastBlinkTime >= blinkInterval) {
        lastBlinkTime = millis();
        ledBlinkState = !ledBlinkState;
    }

    bool leftLedOutput = false;
    bool rightLedOutput = false;

    if (qtHazardLedState) {
        leftLedOutput = ledBlinkState;
        rightLedOutput = ledBlinkState;
    } else {
        leftLedOutput = qtLeftLedState && ledBlinkState;
        rightLedOutput = qtRightLedState && ledBlinkState;
    }

    digitalWrite(LEFT_LED_PIN, leftLedOutput ? HIGH : LOW);
    digitalWrite(RIGHT_LED_PIN, rightLedOutput ? HIGH : LOW);
    digitalWrite(CALL_LED_PIN, qtCallLedState ? HIGH : LOW);
}

void setup() {
    Serial.begin(115200);
    delay(1500);

    // ============================================================
    // Nút nhấn dùng INPUT_PULLUP
    // Đấu: GPIO --- nút nhấn --- GND
    // ============================================================
    pinMode(RIGHT_BUTTON_PIN, INPUT_PULLUP);
    pinMode(LEFT_BUTTON_PIN, INPUT_PULLUP);
    pinMode(HAZARD_BUTTON_PIN, INPUT_PULLUP);
    pinMode(MODE_BUTTON_PIN, INPUT_PULLUP);

    pinMode(CALL_BUTTON_PIN, INPUT_PULLUP);
    pinMode(MESSAGE_BUTTON_PIN, INPUT_PULLUP);

    // ============================================================
    // LED phần cứng nhận trạng thái từ Qt
    // ============================================================
    pinMode(LEFT_LED_PIN, OUTPUT);
    pinMode(RIGHT_LED_PIN, OUTPUT);
    pinMode(CALL_LED_PIN, OUTPUT);

    digitalWrite(LEFT_LED_PIN, LOW);
    digitalWrite(RIGHT_LED_PIN, LOW);
    digitalWrite(CALL_LED_PIN, LOW);

    // ============================================================
    // ADC ESP32-C3
    // GPIO3 = RPM
    // GPIO4 = Speed
    // ============================================================
    analogReadResolution(12);

    analogSetPinAttenuation(TACHO_PIN, ADC_11db);
    analogSetPinAttenuation(SPEED_PIN, ADC_11db);

    int t0 = readAnalogSmooth(TACHO_PIN);
    int s0 = readAnalogSmooth(SPEED_PIN);

    tachoFiltered = t0;
    speedFiltered = s0;
}

void loop() {
    // ============================================================
    // Luôn đọc lệnh Qt gửi xuống trước để LED phản hồi nhanh
    // ============================================================
    readQtSerialCommands();

    bool rightReading = digitalRead(RIGHT_BUTTON_PIN);
    bool leftReading = digitalRead(LEFT_BUTTON_PIN);
    bool hazardReading = digitalRead(HAZARD_BUTTON_PIN);
    bool modeReading = digitalRead(MODE_BUTTON_PIN);

    bool callReading = digitalRead(CALL_BUTTON_PIN);
    bool messageReading = digitalRead(MESSAGE_BUTTON_PIN);

    // ============================================================
    // Nút xi nhan phải
    // Nhấn lần 1 bật, nhấn lần 2 tắt
    // Nếu hazard đang bật thì không cho bật xi nhan riêng
    // ============================================================
    if (isButtonPressedOnce(rightReading,
                            lastRightReading,
                            stableRightState,
                            lastRightDebounceTime)) {
        if (!hazardState) {
            rightTurnState = !rightTurnState;

            if (rightTurnState) {
                leftTurnState = false;
            }
        }
    }

    // ============================================================
    // Nút xi nhan trái
    // Nhấn lần 1 bật, nhấn lần 2 tắt
    // Nếu hazard đang bật thì không cho bật xi nhan riêng
    // ============================================================
    if (isButtonPressedOnce(leftReading,
                            lastLeftReading,
                            stableLeftState,
                            lastLeftDebounceTime)) {
        if (!hazardState) {
            leftTurnState = !leftTurnState;

            if (leftTurnState) {
                rightTurnState = false;
            }
        }
    }

    // ============================================================
    // Nút hazard
    // Nhấn lần 1 bật, nhấn lần 2 tắt
    // Khi bật hazard thì tắt xi nhan trái/phải riêng
    // ============================================================
    if (isButtonPressedOnce(hazardReading,
                            lastHazardReading,
                            stableHazardState,
                            lastHazardDebounceTime)) {
        hazardState = !hazardState;

        if (hazardState) {
            leftTurnState = false;
            rightTurnState = false;
        }
    }

    // ============================================================
    // Nút vật lý chuyển chế độ lái
    //
    // KHÁC VỚI HMI:
    // - Nút vật lý chỉ đổi tuần tự:
    //   NORMAL -> AUTO -> SPORT -> NORMAL
    //
    // HMI:
    // - Chọn trực tiếp NORMAL / AUTO / SPORT.
    // - Khi HMI chọn, Qt gửi M xuống và processQtToken() gán driveMode.
    // ============================================================
    if (isButtonPressedOnce(modeReading,
                            lastModeReading,
                            stableModeState,
                            lastModeDebounceTime)) {
        driveMode++;

        if (driveMode > 2) {
            driveMode = 0;
        }
    }

    // ============================================================
    // Nút vật lý gửi cuộc gọi đến lên HMI
    // ============================================================
    if (isButtonPressedOnce(callReading,
                            lastCallReading,
                            stableCallState,
                            lastCallDebounceTime)) {
        callRequestEvent = true;
    }

    // ============================================================
    // Nút vật lý gửi tin nhắn đến lên HMI
    // ============================================================
    if (isButtonPressedOnce(messageReading,
                            lastMessageReading,
                            stableMessageState,
                            lastMessageDebounceTime)) {
        messageRequestEvent = true;
    }

    // ============================================================
    // Đọc biến trở RPM và Speed
    // ============================================================
    int tachoRaw = readAnalogSmooth(TACHO_PIN);
    int speedRaw = readAnalogSmooth(SPEED_PIN);

    tachoFiltered = filterAlpha * tachoRaw + (1.0 - filterAlpha) * tachoFiltered;
    speedFiltered = filterAlpha * speedRaw + (1.0 - filterAlpha) * speedFiltered;

    int tachoValue = (int)tachoFiltered;
    int speedValue = (int)speedFiltered;

    // ============================================================
    // MỚI SỬA:
    // Ép ADC về đúng 0 hoặc 4095 khi biến trở gần hết hành trình.
    // Sau đó map lại toàn dải để Qt nhận đủ 0 -> 4095.
    // ============================================================
    tachoValue = normalizeAdcValue(tachoValue, TACHO_ADC_MIN, TACHO_ADC_MAX);
    speedValue = normalizeAdcValue(speedValue, SPEED_ADC_MIN, SPEED_ADC_MAX);

    // ============================================================
    // MỚI SỬA:
    // Chống nhảy nhẹ nhưng không chặn giá trị 0 và 4095.
    // ============================================================
    tachoValue = applyAdcDeadband(tachoValue, lastTachoSend);
    speedValue = applyAdcDeadband(speedValue, lastSpeedSend);

    // ============================================================
    // Cập nhật LED theo lệnh Qt gửi xuống
    // ============================================================
    updateHardwareLeds();

    if (millis() - lastSendTime >= sendInterval) {
        lastSendTime = millis();

        lastTachoSend = tachoValue;
        lastSpeedSend = speedValue;

        // ========================================================
        // Gửi dữ liệu sang Qt
        //
        // L    = xi nhan trái
        // R    = xi nhan phải
        // H    = hazard
        // M    = mode: 0 NORMAL, 1 AUTO, 2 SPORT
        // T    = tachometer ADC đã chuẩn hóa 0 -> 4095
        // S    = speedometer ADC đã chuẩn hóa 0 -> 4095
        // CALL = cuộc gọi đến, gửi 1 lần rồi về 0
        // MSG  = tin nhắn đến, gửi 1 lần rồi về 0
        //
        // TR/SR = giá trị ADC sau lọc nhưng trước chuẩn hóa, dùng debug
        // BR/BL/BH/BM/BC/BMSG chỉ để debug trạng thái nút thật
        // ========================================================
        Serial.print("L=");
        Serial.print(leftTurnState ? 1 : 0);

        Serial.print(",R=");
        Serial.print(rightTurnState ? 1 : 0);

        Serial.print(",H=");
        Serial.print(hazardState ? 1 : 0);

        Serial.print(",M=");
        Serial.print(driveMode);

        Serial.print(",T=");
        Serial.print(tachoValue);

        Serial.print(",S=");
        Serial.print(speedValue);

        Serial.print(",CALL=");
        Serial.print(callRequestEvent ? 1 : 0);

        Serial.print(",MSG=");
        Serial.print(messageRequestEvent ? 1 : 0);

        Serial.print(",TR=");
        Serial.print((int)tachoFiltered);

        Serial.print(",SR=");
        Serial.print((int)speedFiltered);

        Serial.print(",BR=");
        Serial.print(rightReading == LOW ? 0 : 1);

        Serial.print(",BL=");
        Serial.print(leftReading == LOW ? 0 : 1);

        Serial.print(",BH=");
        Serial.print(hazardReading == LOW ? 0 : 1);

        Serial.print(",BM=");
        Serial.print(modeReading == LOW ? 0 : 1);

        Serial.print(",BC=");
        Serial.print(callReading == LOW ? 0 : 1);

        Serial.print(",BMSG=");
        Serial.println(messageReading == LOW ? 0 : 1);

        // CALL và MSG là sự kiện 1 lần, gửi xong reset về 0
        callRequestEvent = false;
        messageRequestEvent = false;
    }
}
