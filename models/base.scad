// Base: floor, walls and rear housing. Prints as shown, no supports.
include <common.scad>

module base() {
    difference() {
        union() {
            shell();
            pcb_ribs();
            plate_posts();
        }
        at_key_tabs()   snap_pocket(key_tab_w, key_tab_len);
        at_bezel_tabs() snap_pocket(bez_tab_w, bez_tab_len);
        at_bezel_ridges() ridge_groove();
        usb_opening();
        vents();
        // recesses for 10 mm stick-on rubber feet
        for (x = [-38, 38], y = [10, case_depth - 10])
            translate([x, y, -eps]) cylinder(d = 10.5, h = 0.6);
        // screwdriver notches for prying off the key plate and bezel
        translate([-6, -eps, key_top_z - plate_t - 1]) cube([12, 1.2, 1 + eps]);
        screen_frame() translate([-6, screen_len - bezel_t - 1.1, -60])
            cube([12, 5, 60 - (case_depth - wall + 1.2 - screen_y
                - screen_len*cos(screen_angle))/sin(screen_angle)]);
    }
}

module shell() {
    difference() {
        outer_shape();
        translate([-inner_w/2, wall, floor_t]) cube([inner_w, case_depth - 2*wall, 200]);
        // room for the key plate
        translate([-100, -1, key_top_z - plate_t]) cube([200, plate_back + 1, plate_t + 1]);
        // room for the bezel front and roof
        difference() {
            screen_frame() {
                translate([-100, -20, -bezel_t]) cube([200, 200, 100]);
                translate([-100, screen_len - bezel_t - 0.1, -100]) cube([200, 100, 200]);
            }
            translate([-100, -100, -100]) cube([200, 300, 100 + key_top_z - plate_t]);
        }
    }
}

// Side-wall ribs that hold the CYD against the bezel once it is snapped on.
// The upper pair runs back to the rear wall, stiffening the walls at the snap ridges.
module pcb_ribs() {
    reach = inner_w/2 - 40.7;
    screen_frame() for (s = [-1, 1], r = [[-21, -17.2, 6], [19, 25, 12]])
        translate([s*inner_w/2, board_y, pcb_back - 0.1 - r[2]])
            linear_extrude(r[2]) polygon([
                [s*eps*10, r[0] - reach], [-s*reach, r[0]],
                [-s*reach, r[1]], [s*eps*10, r[1]]
            ]);
}

// Hold up the rear edge of the key plate; key wires pass between them.
module plate_posts() {
    for (x = [-30, -10, 10, 30])
        translate([x - 2, plate_back - 3.2, floor_t - eps])
            cube([4, 3, key_top_z - plate_t - floor_t + eps]);
}

// Sized for the plug body, not just the port: the port sits about 2 mm inside
// the wall, so the plug has to reach through it to seat.
module usb_opening() {
    screen_frame() translate([inner_w/2 - 1, board_y + usb_y, pcb_back + usb_z])
        rotate([90, 0, 90]) linear_extrude(side_wall + 2) offset(usb_corner_r)
            square([for (d = usb_plug) d + 2*usb_gap - 2*usb_corner_r], center = true);
    // shallow channel so the port clears the wall as the bezel goes on
    screen_frame() translate([inner_w/2 - 1, board_y + usb_y - 5.5, pcb_back + usb_z - 2.5])
        cube([1.4, 11, 20]);
}

module vents() {
    for (x = [-30:7.5:30])
        translate([x - 1.5, case_depth - wall - 1, 14]) cube([3, wall + 2, 32]);
}

base();
