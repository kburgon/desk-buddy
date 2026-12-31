// Stopwatch for the Cheap Yellow Display. Key 2 starts/stops, key 3 resets when stopped.
#include <Adafruit_ILI9341.h>
#include <SPI.h>
#include <esp_timer.h>

#include "config.h"
#include "stopwatch.h"

SPIClass tftSpi(HSPI);
Adafruit_ILI9341 tft(&tftSpi, TFT_DC_PIN, TFT_CS_PIN);

Stopwatch stopwatch;
DebouncedKey startStopKey;
DebouncedKey resetKey;
uint64_t lastPressUs = 0;
uint8_t shownBrightness = 0;

// HH:MM:SS layout, in pixels.
constexpr int SCREEN_W = 320;
constexpr int SCREEN_H = 240;
constexpr int DIGIT_W = 38;
constexpr int DIGIT_H = 84;
constexpr int STROKE = 8;
constexpr int COLON_W = 10;
constexpr int GAP = 8;
constexpr int TIME_W = 6 * DIGIT_W + 2 * COLON_W + 7 * GAP;
constexpr int TIME_X = (SCREEN_W - TIME_W) / 2;
constexpr int TIME_Y = (SCREEN_H - DIGIT_H) / 2;

constexpr uint16_t FOREGROUND = ILI9341_WHITE;
constexpr uint16_t BACKGROUND = ILI9341_BLACK;

constexpr uint32_t MAX_SECONDS = 99 * 3600UL + 59 * 60 + 59;

// Lit segments per digit; bits 0-6 are segments A-G.
constexpr uint8_t DIGIT_SEGMENTS[10] = {0x3F, 0x06, 0x5B, 0x4F, 0x66,
                                        0x6D, 0x7D, 0x07, 0x7F, 0x6F};
uint8_t shownSegments[6] = {};  // what is on the screen now

// Left edge of digit 0-5, leaving room for a colon after each pair.
int digitX(int index) {
  return TIME_X + index * (DIGIT_W + GAP) + index / 2 * (COLON_W + GAP);
}

void drawSegment(int x, int segment, uint16_t color) {
  constexpr int MID_Y = (DIGIT_H - STROKE) / 2;
  constexpr int BAR_W = DIGIT_W - 2 * STROKE;
  constexpr int RIGHT_X = DIGIT_W - STROKE;
  constexpr int UPPER_H = MID_Y - STROKE;
  constexpr int LOWER_Y = MID_Y + STROKE;
  constexpr int LOWER_H = DIGIT_H - STROKE - LOWER_Y;
  static constexpr int RECTS[7][4] = {
      {STROKE, 0, BAR_W, STROKE},                  // A: top
      {RIGHT_X, STROKE, STROKE, UPPER_H},          // B: upper right
      {RIGHT_X, LOWER_Y, STROKE, LOWER_H},         // C: lower right
      {STROKE, DIGIT_H - STROKE, BAR_W, STROKE},   // D: bottom
      {0, LOWER_Y, STROKE, LOWER_H},               // E: lower left
      {0, STROKE, STROKE, UPPER_H},                // F: upper left
      {STROKE, MID_Y, BAR_W, STROKE},              // G: middle
  };
  const int *r = RECTS[segment];
  tft.fillRect(x + r[0], TIME_Y + r[1], r[2], r[3], color);
}

// Redraws only the segments that changed, so the screen does not flicker.
void showTime(uint32_t totalSeconds) {
  if (totalSeconds > MAX_SECONDS) totalSeconds = MAX_SECONDS;
  const uint32_t parts[3] = {totalSeconds / 3600, totalSeconds / 60 % 60,
                             totalSeconds % 60};
  for (int i = 0; i < 6; i++) {
    const uint32_t part = parts[i / 2];
    const uint8_t segments = DIGIT_SEGMENTS[i % 2 ? part % 10 : part / 10];
    const uint8_t changed = segments ^ shownSegments[i];
    for (int s = 0; s < 7; s++) {
      if (changed & (1 << s)) {
        drawSegment(digitX(i), s,
                    segments & (1 << s) ? FOREGROUND : BACKGROUND);
      }
    }
    shownSegments[i] = segments;
  }
}

void drawColons() {
  for (int digit : {2, 4}) {
    const int x = digitX(digit) - GAP - COLON_W;
    for (int y : {DIGIT_H / 3, DIGIT_H * 2 / 3}) {
      tft.fillRect(x, TIME_Y + y - COLON_W / 2, COLON_W, COLON_W, FOREGROUND);
    }
  }
}

void setBrightness(uint8_t brightness) {
  if (brightness == shownBrightness) return;
  analogWrite(TFT_BACKLIGHT_PIN, brightness);
  shownBrightness = brightness;
}

void setup() {
  pinMode(KEY_2_PIN, INPUT_PULLUP);
  pinMode(KEY_3_PIN, INPUT_PULLUP);
  pinMode(TFT_BACKLIGHT_PIN, OUTPUT);
  digitalWrite(TFT_BACKLIGHT_PIN, LOW);

  tftSpi.begin(TFT_SCLK_PIN, TFT_MISO_PIN, TFT_MOSI_PIN, TFT_CS_PIN);
  tft.begin();
  tft.setRotation(1);  // makes the library use 320x240 coordinates
  tft.sendCommand(ILI9341_MADCTL, &SCREEN_MADCTL, 1);
  tft.invertDisplay(INVERT_COLORS);
  tft.fillScreen(BACKGROUND);
  drawColons();
  showTime(0);
  setBrightness(FULL_BRIGHTNESS);
  lastPressUs = esp_timer_get_time();
}

void loop() {
  const uint64_t now = esp_timer_get_time();
  if (startStopKey.pressed(digitalRead(KEY_2_PIN) == LOW, now)) {
    stopwatch.toggle(now);
    lastPressUs = now;
  }
  if (resetKey.pressed(digitalRead(KEY_3_PIN) == LOW, now)) {
    stopwatch.reset();
    lastPressUs = now;
  }
  setBrightness(now - lastPressUs < DIM_AFTER_US ? FULL_BRIGHTNESS
                                                 : DIM_BRIGHTNESS);
  showTime(stopwatch.seconds(now));
  delay(1);
}
