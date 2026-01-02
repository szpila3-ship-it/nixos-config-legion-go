{ config, pkgs, ... }:

{
  # Legion Go display settings
  # 8.8" 1920x1200 @ 144Hz
  
  # Auto-rotation support (opcjonalnie)
  # hardware.sensor.iio.enable = true;
  
  # Touchscreen gestures
  services.libinput.touchpad.naturalScrolling = true;
}
