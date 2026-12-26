// Shared dimensions and helpers for the desk-buddy case. All units mm.
//
// World frame:  X = width (0 is centre), Y = away from the user, Z = up, desk at Z=0.
// Screen frame: see screen_frame(). X = width, Y = up the slope, Z = out of the screen.

$fn = 48;
eps = 0.01;

/* ---- Main layout ---- */
screen_angle = 70;    // angle between the screen and the desk
wall         = 2.4;
floor_t      = 2.4;
corner_r     = 3;
inner_w      = 91;    // CYD (86) + room for the snap tabs to flex
outer_w      = inner_w + 2*wall;

/* ---- Keys: Kailh Choc v1 (PG1350) ---- */
key_count    = 4;
key_pitch    = 20;
key_cutout   = 14.0;  // loosen or tighten to suit your printer
key_plate_t  = 1.3;   // thickness the Choc clips grip
key_pocket   = 16;    // thinned area under each switch
key_y        = 13.5;  // key centre, from the front edge
key_top_z    = 14;    // height of the key surface above the desk
plate_t      = 2.4;

/* ---- Cheap Yellow Display: ESP32-2432S028(R), landscape, USB on the right ----
   Board coordinates: origin at the board centre, viewed from the screen side. */
pcb          = [86, 50, 1.6];
pcb_holes    = [78, 42];
pcb_hole_d   = 3.2;
lcd_size     = [69, 50, 3.6];   // height is above the PCB front
view_centre  = [-2.5, 0];       // visible area is offset away from the USB end
view_size    = [58, 44];
usb_span     = [-16.8, 5.8];    // USB opening along the board's short edge
usb_depth    = 12.2;            // USB opening front-to-back; fits plug overmoulds

/* ---- Bezel ---- */
bezel_t      = 2.4;
lcd_gap      = 0.3;   // keeps the bezel from pressing on the touch panel
screen_len   = 65.4;  // length of the sloped face
board_y      = 35;    // board centre, up the slope
screen_y     = 25;    // where the sloped face meets the key surface
case_depth   = screen_y + 39.4;

pcb_front    = -(bezel_t + lcd_gap + lcd_size[2]);  // screen-frame Z
pcb_back     = pcb_front - pcb[2];
plate_back   = screen_y + bezel_t/sin(screen_angle); // rear edge of key plate

/* ---- Snap fits ---- */
tab_t        = 1.2;
tab_gap      = 0.2;   // tab face to wall
bump         = 0.7;   // bump height; grip = bump - tab_gap
key_tab_len  = 8.6;
bez_tab_len  = 10;

function key_x(i) = (i - (key_count-1)/2) * key_pitch;

module screen_frame() {
    translate([0, screen_y, key_top_z]) rotate([screen_angle, 0, 0]) children();
}

// Flexible tab hanging from Z=0 to Z=-len. The wall it grips is the plane Y=0.
module snap_tab(w, len) {
    translate([0, -tab_gap, 0]) rotate([90, 0, 90])
        translate([0, 0, -w/2]) linear_extrude(w) polygon([
            [-tab_t - 0.8, eps], [-tab_t, -0.8], [-tab_t, -len], [0, -len],
            [0, -len + 0.4], [bump, -len + 1.6], [bump, -len + 2],
            [0, -len + 2 + bump], [0, eps]
        ]);
}

// Matching recess, cut into the wall.
module snap_pocket(w, len) {
    top = -len + 2 + bump - tab_gap + 0.1;
    bottom = -len + 0.2;
    translate([-w/2 - 0.4, -eps, bottom]) cube([w + 0.8, bump - tab_gap + 0.3, top - bottom]);
}

// Tab positions, shared by the tabs and their pockets. Child 0 is wide, child 1 narrow.
module at_key_tabs() {
    translate([0, 0, key_top_z - plate_t]) {
        for (x = [-26, 26]) translate([x, wall, 0]) rotate(180) children();
        for (s = [-1, 1]) translate([s*inner_w/2, 14, 0]) rotate(-s*90) children();
    }
}
module at_bezel_tabs() {
    screen_frame() for (s = [-1, 1], y = [-29.5, 10])
        translate([s*inner_w/2, board_y + y, -bezel_t]) rotate(-s*90) children();
}
key_tab_w = 12;
bez_tab_w = 6.6;

// Complete outside shape of the case; parts are cut from this.
module outer_shape() {
    intersection() {
        union() {
            translate([-outer_w/2, 0, 0]) cube([outer_w, case_depth, key_top_z]);
            intersection() {
                screen_frame() translate([-outer_w/2, -60, -120])
                    cube([outer_w, 60 + screen_len, 120]);
                translate([-outer_w/2, 0, key_top_z - eps]) cube([outer_w, case_depth, 200]);
            }
        }
        linear_extrude(200) translate([-outer_w/2 + corner_r, corner_r])
            offset(corner_r) square([outer_w - 2*corner_r, case_depth - 2*corner_r]);
    }
}
