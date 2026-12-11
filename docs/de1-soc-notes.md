# DE1-SoC notes

- Board: DE1-SoC rev G (PCB marking "G0"). Use the rev.F/rev.G CD-ROM (v5.1.3) and User Manual (v2.0.4).
- Revision ID page: https://www.terasic.com.tw/cgi-bin/page/archive.pl?Language=English&No=886
- JTAG chain (rev C+): USB-Blaster -> HPS -> FPGA. In Programmer, put the .sof on the 5CSEMA5 row.

## GPIO 0 header (JP1)
- Pin 1 is at the end nearest the micro SD slot (opposite the "GPIO 0" label).
- Numbering zigzags in pairs: 1|2, 3|4, ... 39|40.
- Pin 1 = GPIO_0[0] = PIN_AC18
- Pin 11 = 5 V, Pin 12 = GND, Pin 29 = 3.3 V, Pin 30 = GND
- 3.3 V logic only.

## Pins used so far
| Signal | Pin |
|---|---|
| CLOCK_50 | PIN_AF14 |
| KEY[0] | PIN_AA14 |
| LEDR[0] | PIN_V16 |
| LEDR[1] | PIN_W16 |
| GPIO_0[0] | PIN_AC18 |

All 3.3-V LVTTL.

## Camera / video in
- Caddx Ant connector pads: power, GND, VIDEO, GND, OSD (check the silkscreen).
- Powered from bench supply: 5 V, ~120 mA draw. Use the (-) terminal, not earth.
- One common ground: camera GND + bench (-) + RCA shield.
- No signal = ADV7180 free-run blue screen.
- TV demo VGA output runs on TD_CLK27 (decoder clock), so output timing is locked to the input.
