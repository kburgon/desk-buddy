# Case models

Open `assembly.scad` to see the whole device. Set `explode = 25` to see it come apart.

Print these three, as oriented, without supports. PETG is best for the snap tabs.

| File | Part |
| --- | --- |
| `base.scad` | Floor, walls and rear housing |
| `key_plate.scad` | Plate for four Kailh Choc v1 switches |
| `display_bezel.scad` | Screen frame and roof |

`common.scad` holds all dimensions. `mockups.scad` is only for checking fit.

## Assembly

1. Clip the switches into the key plate, without keycaps, and wire them.
2. Snap the key plate into the base.
3. Put the display on the bezel pegs, USB on the right seen from the front.
4. Connect the key wires, then snap the bezel on, pushing square to the screen.
5. Fit the keycaps last; they block the bezel.

To open it, pry at the notches at the front centre and the top of the back.

## Check before printing

- Measured for the ESP32-2432S028(R): 86 x 50 mm board, holes 78 x 42 mm apart.
- The USB opening fits a USB-C plug only; a micro-USB port is covered.
- Check `usb_y` against your board: port centre, 23.3 mm up from the bottom edge.
- Print `key_plate.scad` first to test the switch fit; adjust `key_cutout` if needed.
- If the snaps are too tight or loose, adjust `bump` and `tab_gap`
  (tabs) or `ridge_h` (upper bezel ridges).
- The microSD slot can only be reached with the bezel off.
