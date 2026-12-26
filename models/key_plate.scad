// Key plate: holds four Kailh Choc v1 switches. Prints face down, no supports.
include <common.scad>

module key_plate() {
    difference() {
        intersection() {
            outer_shape();
            translate([-100, -1, key_top_z - plate_t])
                cube([200, plate_back - 0.2 + 1, plate_t]);
        }
        for (i = [0:key_count-1]) translate([key_x(i), key_y, 0]) {
            translate([-key_cutout/2, -key_cutout/2, 0]) cube([key_cutout, key_cutout, 50]);
            translate([-key_pocket/2, -key_pocket/2, 0])
                cube([key_pocket, key_pocket, key_top_z - key_plate_t]);
        }
    }
    at_key_tabs() snap_tab(key_tab_w, key_tab_len);
}

translate([0, 0, key_top_z]) rotate([180, 0, 0]) key_plate();
