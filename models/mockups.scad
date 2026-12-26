// Stand-ins for the bought parts, for checking fit. Not for printing.
include <common.scad>

module cyd() {
    screen_frame() translate([0, board_y, pcb_back]) {
        color("gold") difference() {
            translate([-pcb[0]/2, -pcb[1]/2, 0]) cube(pcb);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*pcb_holes[0]/2, sy*pcb_holes[1]/2, -1]) cylinder(d = pcb_hole_d, h = 4);
        }
        color("#222") translate([-lcd_size[0]/2, -lcd_size[1]/2, pcb[2]]) cube(lcd_size);
        color("silver") {
            translate([36.5, usb_y - 4.55, usb_z - 1.6]) cube([7.1, 9.1, 3.2]); // USB-C
            translate([-2.6, -24.9, -1.8]) cube([15, 15, 1.8]);     // microSD slot
        }
        color("white") {
            for (x = [-32.8, -16.8]) translate([x, -24.9, -3.5]) cube([10, 4.3, 3.5]); // P3, CN1
            translate([37.5, 4, -3.5]) cube([4.5, 10, 3.5]);        // P1
            translate([11.4, 20.6, -4.6]) cube([7.6, 3.2, 4.6]);    // speaker
            for (x = [-31.4, -35.4]) translate([x, 17.2, -4.7]) cube([3.5, 6, 4.7]); // buttons
        }
        color("#444") translate([-43, -9, -3]) cube([25.4, 18, 3]); // ESP32
    }
}

module usb_plug() {
    color("#333") screen_frame() translate([43.7, board_y + usb_y, pcb_back + usb_z])
        rotate([90, 0, 90]) linear_extrude(25) offset(usb_corner_r)
            square([for (d = usb_plug) d - 2*usb_corner_r], center = true);
}

module choc_keys() {
    for (i = [0:key_count-1]) translate([key_x(i), key_y, key_top_z]) {
        color("#333") {
            translate([-7.5, -7.5, 0]) cube([15, 15, 2]);
            translate([-6.9, -6.9, -2.2]) cube([13.8, 13.8, 2.2 + eps]);
            translate([0, 0, -5.2]) cylinder(d = 3.4, h = 4);
        }
        color("white") translate([-8.75, -8.25, 4.5]) cube([17.5, 16.5, 3]);
    }
}
