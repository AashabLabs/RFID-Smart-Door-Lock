#include <SPI.h>
#include <MFRC522.h>
#include <Servo.h>

#define SS_PIN 10
#define RST_PIN 9
#define SERVO_PIN 3
#define GREEN_LED 5
#define RED_LED 6
#define BUZZER 7

MFRC522 mfrc522(SS_PIN, RST_PIN);
Servo doorLock;

// Replace this with your RFID card UID
byte authorizedUID[4] = {0xDE, 0xAD, 0xBE, 0xEF};

void setup() {
  Serial.begin(9600);
  SPI.begin();
  mfrc522.PCD_Init();

  doorLock.attach(SERVO_PIN);
  doorLock.write(0); // Locked

  pinMode(GREEN_LED, OUTPUT);
  pinMode(RED_LED, OUTPUT);
  pinMode(BUZZER, OUTPUT);

  digitalWrite(GREEN_LED, LOW);
  digitalWrite(RED_LED, LOW);

  Serial.println("RFID Door Lock Ready");
}

void loop() {

  if (!mfrc522.PICC_IsNewCardPresent())
    return;

  if (!mfrc522.PICC_ReadCardSerial())
    return;

  bool access = true;

  for (byte i = 0; i < 4; i++) {
    if (mfrc522.uid.uidByte[i] != authorizedUID[i]) {
      access = false;
      break;
    }
  }

  if (access) {
    Serial.println("Access Granted");

    digitalWrite(GREEN_LED, HIGH);

    doorLock.write(90);     // Unlock
    delay(5000);

    doorLock.write(0);      // Lock

    digitalWrite(GREEN_LED, LOW);
  }
  else {

    Serial.println("Access Denied");

    digitalWrite(RED_LED, HIGH);

    tone(BUZZER, 1000);
    delay(1000);
    noTone(BUZZER);

    digitalWrite(RED_LED, LOW);
  }

  mfrc522.PICC_HaltA();
}