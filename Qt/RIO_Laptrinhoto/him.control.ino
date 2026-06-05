/* * CODE TEST TOÀN DIỆN MẠCH ESP32 - LOGIC ĐÈN Ô TÔ CHUẨN
 * - Không dùng lệnh viết tắt, 100% sử dụng if-else tường minh.
 * - Xi nhan, Cos, Pha là công tắc GẠT (Switch: Gạt bật, Gạt tắt).
 * - Sương mù (SM) là nút NHẤN (Phụ thuộc vào Cos/Pha).
 * - Bật Pha thì Cos cũng sáng. Tắt Cos/Pha thì SM tự tắt.
 */

// --- ĐỊNH NGHĨA CHÂN (INPUT) ---
// Do Cos/Pha dùng Switch, ta lấy chân 22 làm Nút Sương Mù
const int BTN_SM       = 22; // IN22 (Nút nhấn Sương mù)
const int BTN_HAZARD   = 23; // IN23 (Nút nhấn Hazard)
const int BTN_ASL      = 21; // IN21 (Nút nhấn ASL)
const int BTN_DOOR     = 19; // IN19 (Nút nhấn Cửa)
const int BTN_SEATBELT = 18; // IN18 (Nút nhấn Seatbelt)

const int SW_XI_NHANH_1 = 33; // IN33 (Công tắc gạt Trái)
const int SW_XI_NHANH_2 = 32; // IN32 (Công tắc gạt Phải)
const int SW_DEN_COS_1  = 4;  // IN04 (Công tắc gạt Cos)
const int SW_DEN_COS_2  = 5;  // IN05 (Công tắc gạt Pha)

// --- ĐỊNH NGHĨA CHÂN ĐÈN LED (OUTPUT) ---
const int LED_ASL    = 13; // OUT13 -> IO16
const int LED_PHA    = 27; // OUT27 -> IO27
const int LED_TRAI   = 12; // OUT12 -> IO14
const int LED_PHAI   = 14; // OUT14 -> IO12
const int LED_COS    = 26; // OUT26 -> IO26
const int LED_SM     = 25; // OUT25 -> IO25

// --- ĐỊNH NGHĨA CHÂN BIẾN TRỞ ---
const int VR_TOUR  = 35; // JN35 -> IO35
const int VR_SPEED = 34; // JN34 -> IO34

unsigned long previousMillis = 0;
const long interval = 100; // 0.1s gửi/in data 1 lần

// --- BIẾN NHÁY LED (BLINK) ---
unsigned long previousBlinkMillis = 0;
const long blinkInterval = 500; // Nháy 0.5s/lần
bool ledBlinkState = false;     

// ====================================================
// BIẾN TRẠNG THÁI DÙNG CHUNG (CHO CẢ NÚT VÀ MÀN HÌNH)
// ====================================================
int leftTurnState  = 0; 
int rightTurnState = 0;
int phaState       = 0;
int cosState       = 0;
int smState        = 0;
int hazardState    = 0;

int doorErrorState     = 1; 
int seatbeltErrorState = 1; 
int aslErrorState      = 1; 

// --- BIẾN LƯU TRẠNG THÁI TRƯỚC ĐÓ ĐỂ BẮT SỰ KIỆN ---
int lastSwLeft    = HIGH;
int lastSwRight   = HIGH;
int lastSwCos     = HIGH;
int lastSwPha     = HIGH;

int lastBtnSm       = HIGH; 
int lastBtnHazard   = HIGH;
int lastBtnDoor     = HIGH;
int lastBtnSeatbelt = HIGH;
int lastBtnAsl      = HIGH;


void setup() {
  Serial.begin(115200);
  delay(1000);
  Serial.println("--- HỆ THỐNG LOGIC ĐÈN CHUẨN - BẮT ĐẦU TEST ---");

  pinMode(BTN_SM, INPUT_PULLUP);
  pinMode(BTN_HAZARD, INPUT_PULLUP);
  pinMode(BTN_ASL, INPUT_PULLUP);
  pinMode(BTN_DOOR, INPUT_PULLUP);
  pinMode(BTN_SEATBELT, INPUT_PULLUP);
  
  pinMode(SW_XI_NHANH_1, INPUT_PULLUP);
  pinMode(SW_XI_NHANH_2, INPUT_PULLUP);
  pinMode(SW_DEN_COS_1, INPUT_PULLUP);
  pinMode(SW_DEN_COS_2, INPUT_PULLUP);

  pinMode(LED_ASL, OUTPUT);
  pinMode(LED_PHA, OUTPUT);
  pinMode(LED_TRAI, OUTPUT);
  pinMode(LED_PHAI, OUTPUT);
  pinMode(LED_COS, OUTPUT);
  pinMode(LED_SM, OUTPUT);

  // Tắt hết LED ban đầu
  digitalWrite(LED_ASL, LOW);
  digitalWrite(LED_PHA, LOW);
  digitalWrite(LED_TRAI, LOW);
  digitalWrite(LED_PHAI, LOW);
  digitalWrite(LED_COS, LOW);
  digitalWrite(LED_SM, LOW);
}

void loop() {
  unsigned long currentMillis = millis();

  // ====================================================
  // 0. TẠO NHỊP NHÁY (BLINK) CHO LED
  // ====================================================
  if (currentMillis - previousBlinkMillis >= blinkInterval) {
    previousBlinkMillis = currentMillis;
    if (ledBlinkState == true) {
      ledBlinkState = false;
    } else {
      ledBlinkState = true;
    }
  }

  // ====================================================
  // 1. ĐỌC LỆNH TỪ QT & CẬP NHẬT TRẠNG THÁI DÙNG CHUNG
  // ====================================================
  if (Serial.available() > 0) {
    String incomingCmd = Serial.readStringUntil('\n');
    incomingCmd.trim(); 

    if (incomingCmd.startsWith("CMD:")) {
      String dataStr = incomingCmd.substring(4); 
      int values[9] = {0}; 
      int valueIndex = 0;
      int startIndex = 0;

      for (int i = 0; i < dataStr.length(); i++) {
        if (dataStr.charAt(i) == ',') {
          values[valueIndex] = dataStr.substring(startIndex, i).toInt();
          valueIndex++;
          startIndex = i + 1;
        }
      }
      if (valueIndex < 9) {
        values[valueIndex] = dataStr.substring(startIndex).toInt();
      }

      if (values[0] == 1) { leftTurnState = 1; } else { leftTurnState = 0; }
      if (values[1] == 1) { rightTurnState = 1; } else { rightTurnState = 0; }
      if (values[2] == 1) { phaState = 1; } else { phaState = 0; }
      if (values[3] == 1) { cosState = 1; } else { cosState = 0; }
      
      // Màn hình QT gửi lệnh bật SM
      if (values[4] == 1) { 
        if (cosState == 1 || phaState == 1) {
          smState = 1; 
        } else {
          smState = 0; // Chống gian lận từ màn hình
        }
      } else { 
        smState = 0; 
      }
      
      aslErrorState      = values[5];
      hazardState        = values[6];
      doorErrorState     = values[7];
      seatbeltErrorState = values[8];
    }
  }

  // ====================================================
  // 2. XỬ LÝ CÔNG TẮC GẠT (SWITCH: COS, PHA, TRÁI, PHẢI)
  // Bắt sự kiện: Gạt xuống (LOW) -> Bật. Gạt lên (HIGH) -> Tắt
  // ====================================================
  
  // ---> CÔNG TẮC COS
  int currentSwCos = digitalRead(SW_DEN_COS_1);
  if (currentSwCos == LOW && lastSwCos == HIGH) {
    cosState = 1;
  } else if (currentSwCos == HIGH && lastSwCos == LOW) {
    cosState = 0;
  }
  lastSwCos = currentSwCos;

  // ---> CÔNG TẮC PHA
  int currentSwPha = digitalRead(SW_DEN_COS_2);
  if (currentSwPha == LOW && lastSwPha == HIGH) {
    phaState = 1;
  } else if (currentSwPha == HIGH && lastSwPha == LOW) {
    phaState = 0;
  }
  lastSwPha = currentSwPha;

  // ---> CÔNG TẮC XI NHAN TRÁI
  int currentSwLeft = digitalRead(SW_XI_NHANH_1);
  if (currentSwLeft == LOW && lastSwLeft == HIGH) {
    leftTurnState = 1;
  } else if (currentSwLeft == HIGH && lastSwLeft == LOW) {
    leftTurnState = 0;
  }
  lastSwLeft = currentSwLeft;

  // ---> CÔNG TẮC XI NHAN PHẢI
  int currentSwRight = digitalRead(SW_XI_NHANH_2);
  if (currentSwRight == LOW && lastSwRight == HIGH) {
    rightTurnState = 1;
  } else if (currentSwRight == HIGH && lastSwRight == LOW) {
    rightTurnState = 0;
  }
  lastSwRight = currentSwRight;

  // ====================================================
  // 3. XỬ LÝ NÚT NHẤN (TOGGLE: SƯƠNG MÙ, CỬA, SEATBELT, ASL, HAZARD)
  // ====================================================

  // ---> NÚT SƯƠNG MÙ (SM)
  int currentBtnSm = digitalRead(BTN_SM);
  if (currentBtnSm == LOW && lastBtnSm == HIGH) {
    // Chỉ cho phép thao tác nếu Cos hoặc Pha đang bật
    if (cosState == 1 || phaState == 1) {
      if (smState == 1) { smState = 0; } else { smState = 1; }
    } else {
      Serial.println("-> LỖI: PHẢI BẬT ĐÈN COS HOẶC PHA TRƯỚC KHI BẬT SƯƠNG MÙ!");
    }
    delay(50); 
  }
  lastBtnSm = currentBtnSm;

  // LUÔN KIỂM TRA: Nếu tắt cả Cos và Pha -> Tự động tắt SM
  if (cosState == 0 && phaState == 0) {
    if (smState == 1) {
      smState = 0;
      Serial.println("-> HỆ THỐNG CHÍNH TẮT: TỰ ĐỘNG TẮT SƯƠNG MÙ!");
    }
  }

  // ---> NÚT CỬA
  int currentBtnDoor = digitalRead(BTN_DOOR);
  if (currentBtnDoor == LOW && lastBtnDoor == HIGH) {
    if (doorErrorState == 1) { doorErrorState = 0; } else { doorErrorState = 1; }
    delay(50); 
  }
  lastBtnDoor = currentBtnDoor;

  // ---> NÚT SEATBELT
  int currentBtnSeatbelt = digitalRead(BTN_SEATBELT);
  if (currentBtnSeatbelt == LOW && lastBtnSeatbelt == HIGH) {
    if (seatbeltErrorState == 1) { seatbeltErrorState = 0; } else { seatbeltErrorState = 1; }
    delay(50);
  }
  lastBtnSeatbelt = currentBtnSeatbelt;

  // ---> NÚT ASL
  int currentBtnAsl = digitalRead(BTN_ASL);
  if (currentBtnAsl == LOW && lastBtnAsl == HIGH) {
    if (aslErrorState == 1) { aslErrorState = 0; } else { aslErrorState = 1; }
    delay(50);
  }
  lastBtnAsl = currentBtnAsl;

  // ---> NÚT HAZARD
  int currentBtnHazard = digitalRead(BTN_HAZARD);
  if (currentBtnHazard == LOW && lastBtnHazard == HIGH) {
    if (hazardState == 1) { hazardState = 0; } else { hazardState = 1; }
    delay(50);
  }
  lastBtnHazard = currentBtnHazard;


  // ====================================================
  // 4. IN TEXT RA MÀN HÌNH DEBUG & GỬI LÊN QT
  // ====================================================
  if (currentMillis - previousMillis >= interval) {
    previousMillis = currentMillis;
    int valueTour = analogRead(VR_TOUR);
    int valueSpeed = analogRead(VR_SPEED);

    // --- PHẦN IN RA CHO BẠN ĐỌC ---
    Serial.print("[TEST] Biến trở -> Tour: "); Serial.print(valueTour);
    Serial.print(" | Speed: "); Serial.println(valueSpeed);
    
    if (phaState == 1) { Serial.println("-> Đang BẬT Pha"); }
    if (cosState == 1) { Serial.println("-> Đang BẬT Cos"); }
    if (smState == 1) { Serial.println("-> Đang BẬT Sương mù"); }
    if (leftTurnState == 1) { Serial.println("-> Đang BẬT Xi nhan Trái"); }
    if (rightTurnState == 1) { Serial.println("-> Đang BẬT Xi nhan Phải"); }
    if (hazardState == 1) { Serial.println("-> Đang BẬT Hazard"); }

    if (doorErrorState == 1) { Serial.println("-> Cảnh báo: LỖI CỬA"); }
    if (seatbeltErrorState == 1) { Serial.println("-> Cảnh báo: LỖI SEATBELT"); }
    if (aslErrorState == 1) { Serial.println("-> Cảnh báo: LỖI ASL"); }
    Serial.println("-----------------------------------");

    // --- PHẦN GỬI CHUỖI DATA CHO QT ĐỌC ---
    Serial.print("DATA:");
    Serial.print(valueTour); Serial.print(",");
    Serial.print(valueSpeed); Serial.print(",");
    Serial.print(leftTurnState); Serial.print(",");
    Serial.print(rightTurnState); Serial.print(",");
    Serial.print(phaState); Serial.print(",");
    Serial.print(cosState); Serial.print(",");
    Serial.print(smState); Serial.print(",");
    Serial.print(aslErrorState); Serial.print(",");
    Serial.print(hazardState); Serial.print(",");
    Serial.print(doorErrorState); Serial.print(",");
    Serial.println(seatbeltErrorState);
  }


  // ====================================================
  // 5. ĐIỀU KHIỂN ĐÈN LED TRÊN MẠCH (DÙNG IF-ELSE TƯỜNG MINH)
  // ====================================================
  
  // ---> ĐÈN ASL (ĐÈN BÁO LỖI TỔNG HỢP) <---
  if (aslErrorState == 1 || doorErrorState == 1 || seatbeltErrorState == 1) {
    digitalWrite(LED_ASL, HIGH);
  } else {
    digitalWrite(LED_ASL, LOW);
  }

  // ---> ĐÈN PHA
  if (phaState == 1) {
    digitalWrite(LED_PHA, HIGH);
  } else {
    digitalWrite(LED_PHA, LOW);
  }

  // ---> ĐÈN COS (Cos sáng nếu Cos bật HOẶC Pha đang bật)
  if (cosState == 1 || phaState == 1) {
    digitalWrite(LED_COS, HIGH);
  } else {
    digitalWrite(LED_COS, LOW);
  }

  // ---> ĐÈN SƯƠNG MÙ
  if (smState == 1) {
    digitalWrite(LED_SM, HIGH);
  } else {
    digitalWrite(LED_SM, LOW);
  }

  // ---> NHÁY LED XI NHAN TRÁI
  if (leftTurnState == 1 || hazardState == 1) {
    if (ledBlinkState == true) {
      digitalWrite(LED_TRAI, HIGH);
    } else {
      digitalWrite(LED_TRAI, LOW);
    }
  } else {
    digitalWrite(LED_TRAI, LOW);
  }

  // ---> NHÁY LED XI NHAN PHẢI
  if (rightTurnState == 1 || hazardState == 1) {
    if (ledBlinkState == true) {
      digitalWrite(LED_PHAI, HIGH);
    } else {
      digitalWrite(LED_PHAI, LOW);
    }
  } else {
    digitalWrite(LED_PHAI, LOW);
  }

  delay(20); 
}