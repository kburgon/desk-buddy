# Firmware

`stopwatch/` is an Arduino sketch for the ESP32-2432S028 (Cheap Yellow Display).
It shows a stopwatch as `HH:MM:SS`, up to 99:59:59.

## Keys

Counted from the left. Wire each switch between its pin and GND.

| Key | Action | Pin |
| --- | --- | --- |
| 1 | Not used yet | - |
| 2 | Start/stop | GPIO22 (CN1) |
| 3 | Reset to zero, only when stopped | GPIO27 (CN1) |
| 4 | Not used yet | - |

The backlight dims after 30 seconds without a key press, even while the
stopwatch runs. Pressing key 2 or 3 restores full brightness and still does the
key's action.

Change the pins, screen rotation, color inversion, dim delay or brightness in
`stopwatch/config.h`.

## Build and upload

Needs the `esp32:esp32` core and the `Adafruit ILI9341` library.

```sh
arduino-cli compile -b esp32:esp32:esp32 src/stopwatch
arduino-cli upload -b esp32:esp32:esp32 -p /dev/ttyUSB0 src/stopwatch
```
