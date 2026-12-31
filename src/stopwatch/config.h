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

// This panel is landscape by default, unlike most ILI9341 panels, so the
// library's landscape rotations would turn the picture to portrait.
// Value for the controller's MADCTL register. 0x88 is upright with USB on the
// right; 0x48 turns it 180 degrees. 0x08 and 0xC8 mirror the picture.
constexpr uint8_t SCREEN_MADCTL = 0x88;
constexpr bool INVERT_COLORS = false;   // use true if the background is white

// Backlight brightness, 0-255. It dims when no key is pressed for DIM_AFTER_US.
constexpr uint8_t FULL_BRIGHTNESS = 255;
constexpr uint8_t DIM_BRIGHTNESS = 25;
constexpr uint64_t DIM_AFTER_US = 30 * 1000000ULL;

// Keys, counted from the left. Each switch connects its pin to GND.
// Keys 1 and 4 are not used yet.
constexpr uint8_t KEY_2_PIN = 22;  // start/stop, on connector CN1
constexpr uint8_t KEY_3_PIN = 27;  // reset, on connector CN1
