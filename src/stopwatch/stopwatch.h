// Stopwatch timekeeping and key debouncing. No hardware access.
#pragma once
#include <stdint.h>

class Stopwatch {
 public:
  void toggle(uint64_t nowUs) {
    if (running_) {
      accumulatedUs_ += nowUs - startedUs_;
    } else {
      startedUs_ = nowUs;
    }
    running_ = !running_;
  }

  // Returns to zero. Does nothing while running.
  void reset() {
    if (!running_) accumulatedUs_ = 0;
  }

  uint32_t seconds(uint64_t nowUs) const {
    const uint64_t us = accumulatedUs_ + (running_ ? nowUs - startedUs_ : 0);
    return us / 1000000;
  }

 private:
  bool running_ = false;
  uint64_t startedUs_ = 0;
  uint64_t accumulatedUs_ = 0;
};

class DebouncedKey {
 public:
  // Returns true once per press, when the key has been down for DEBOUNCE_US.
  bool pressed(bool down, uint64_t nowUs) {
    if (down != lastDown_) {
      lastDown_ = down;
      changedUs_ = nowUs;
    }
    if (down == stableDown_ || nowUs - changedUs_ < DEBOUNCE_US) return false;
    stableDown_ = down;
    return down;
  }

 private:
  static constexpr uint64_t DEBOUNCE_US = 20000;
  bool lastDown_ = false;
  bool stableDown_ = false;
  uint64_t changedUs_ = 0;
};
