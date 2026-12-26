// Whole device, for viewing. Print base, key_plate and display_bezel instead.
include <common.scad>
use <base.scad>
use <key_plate.scad>
use <display_bezel.scad>
use <mockups.scad>

explode    = 0;     // try 25 to see how the parts go together
show_parts = true;  // show the CYD, USB plug and keys

color("SteelBlue") base();
translate([0, 0, explode]) {
    color("LightSteelBlue") key_plate();
    if (show_parts) choc_keys();
}
translate([0, -explode*sin(screen_angle), explode*(1 + cos(screen_angle))]) {
    color("LightSteelBlue") display_bezel();
    if (show_parts) cyd();
}
if (show_parts && explode == 0) usb_plug();
