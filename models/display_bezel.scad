// Display bezel: screen frame and roof. Prints face down, no supports.
include <common.scad>

module display_bezel() {
    difference() {
        intersection() {
            outer_shape();
            translate([-100, -1, key_top_z + 0.05]) cube([200, 200, 200]); // just clears the key plate
            screen_frame() union() {
                translate([-100, -20, -bezel_t]) cube([200, 200, bezel_t + 1]);
                translate([-100, screen_len - bezel_t, -100]) cube([200, 100, 101]);
            }
        }
        window();
    }
    pcb_mounts();
    at_bezel_tabs() snap_tab(bez_tab_w, bez_tab_len);
    at_bezel_ridges() snap_ridge();
}

// Screen window, chamfered so the edge does not block touches.
module window() {
    screen_frame() translate([view_centre[0], board_y + view_centre[1], 0]) hull() {
        translate([0, 0, -bezel_t - eps]) linear_extrude(eps)
            square(view_size, center = true);
        translate([0, 0, eps]) linear_extrude(eps)
            square([view_size[0] + 3.4, view_size[1] + 3.4], center = true);
    }
}

// Standoffs with pegs that go through the CYD mounting holes.
module pcb_mounts() {
    screen_frame() for (sx = [-1, 1], sy = [-1, 1])
        translate([sx*pcb_holes[0]/2, board_y + sy*pcb_holes[1]/2, 0]) {
            translate([0, 0, pcb_front]) cylinder(d = 6, h = -pcb_front - bezel_t + eps);
            translate([0, 0, pcb_back - 1.2]) cylinder(d1 = 1.8, d2 = pcb_hole_d - 0.4, h = 1);
            translate([0, 0, pcb_back - 0.2 - eps])
                cylinder(d = pcb_hole_d - 0.4, h = pcb[2] + 0.2 + 2*eps);
        }
}

rotate([180, 0, 0]) rotate([-screen_angle, 0, 0])
    translate([0, -screen_y, -key_top_z]) display_bezel();
