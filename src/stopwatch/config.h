// Hardware settings for the ESP32-2432S028 (Cheap Yellow Display).
#pragma once
#include <stdint.h>

// Display wiring; fixed by the board.
constexpr int8_t TFT_SCLK_PIN = 14;
constexpr int8_t TFT_MISO_PIN = 12;
constexpr int8_t TFT_MOSI_PIN = 13;
constexpr int8_t TFT_CS_PIN = 15;
constexpr int8_t TFT_DC_PIN = 2;
constexpr int8_t TFT_BACKLIGHT_PIN = 21;

constexpr uint8_t SCREEN_ROTATION = 1;  // use 3 if the picture is upside down
constexpr bool INVERT_COLORS = false;   // use true if the background is white

// Keys, counted from the left. Each switch connects its pin to GND.
// Keys 1 and 4 are not used yet.
constexpr uint8_t KEY_2_PIN = 22;  // start/stop, on connector CN1
constexpr uint8_t KEY_3_PIN = 27;  // reset, on connector CN1
