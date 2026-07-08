# RFID-Smart-Door-Lock

🔐 RFID Smart Door Lock using Arduino Nano

An RFID-based smart door lock system built using an Arduino Nano, RC522 RFID reader, and SG90 servo motor. The system allows access only to authorized RFID cards or key tags, making it a simple and affordable security solution for educational and home automation projects.

📌 Features

- RFID-based authentication
- Automatic door locking and unlocking
- Supports multiple authorized RFID cards
- LED status indication
- Easy to build and customize
- Low-cost hardware

🛠️ Hardware Used

- Arduino Nano
- RC522 RFID Reader
- SG90 Servo Motor
- RFID Cards/Key Tags
- LEDs
- Buzzer (Optional)
- Breadboard
- Jumper Wires
- 5V Power Supply

💻 Software Requirements

- Arduino IDE
- MFRC522 Library
- Servo Library

🔌 Circuit Connections

RC522 to Arduino Nano

RC522| Arduino
SDA| D10
SCK| D13
MOSI| D11
MISO| D12
RST| D9
3.3V| 3.3V
GND| GND

Servo Motor

Servo| Arduino
Signal| D3
VCC| 5V
GND| GND

🚀 Getting Started

1. Download or clone this repository.
2. Open the Arduino code in Arduino IDE.
3. Install the required libraries.
4. Connect the hardware according to the wiring table.
5. Upload the code to the Arduino Nano.
6. Scan an authorized RFID card to unlock the door.


Before using the code
You must replace:
byte authorizedUID[4] = {0xDE, 0xAD, 0xBE, 0xEF};
with the UID of your own RFID card. You can first upload the DumpInfo example from the MFRC522 library to read your card's UID.


🔮 Future Improvements

- OLED display
- Keypad authentication
- Fingerprint sensor
- Wi-Fi monitoring using ESP32
- Mobile app integration