# FPV Latency Tester (DE1-SoC)

Measures FPV camera glass-to-glass latency on a Terasic DE1-SoC (Cyclone V, 5CSEMA5F31C6, rev G).
FPGA flashes an LED in front of the camera and times when it shows up in the decoded video.

![Live FPV feed through the FPGA](docs/media/stage2_live_feed_monitor.jpg)

## Stages
- [x] 01_stage1_blink: toolchain check (LED blink, button, GPIO LED)
- [x] 02_video_passthrough: Caddx Ant camera feed on monitor (Terasic TV demo)
- [ ] 03: detection box on screen
- [ ] 04: latency measurement on 7-segment
- [ ] 05: stats (min/avg/max)
- [ ] 06: on-screen results

## Setup
- Quartus Prime Lite. Open the `.qpf` in a stage folder, compile, program.
- Display: DE1-SoC VGA -> Insignia VGA-to-HDMI adapter -> monitor (640x480).
- Camera: Caddx Ant on a bench supply (5 V, ~120 mA). Video -> RCA center, camera GND + bench (-) -> RCA shield, into the board's VIDEO IN jack.

Terasic DE1-SoC System CD (rev.F/rev.G, v5.1.3) is not included. Download it from Terasic's DE1-SoC page. Stage 02 is their `DE1_SoC_TV` demo.

Notes: [docs/de1-soc-notes.md](docs/de1-soc-notes.md)

## Media
Stage 1
- [Programming + blink (video)](docs/media/stage1_program_and_blink.mp4)
- [GPIO LED blink (video)](docs/media/stage1_gpio_led_blink.mp4)
- ![](docs/media/stage1_gpio_header_wiring.jpg)

Stage 2
- [Live feed (video)](docs/media/stage2_live_feed.mp4)
- ![](docs/media/stage2_camera_wired_setup.jpg)
- ![](docs/media/stage2_caddx_ant_and_rca_cable.jpg)
- ![](docs/media/stage2_tv_demo_blue_freerun.jpg)

More in [docs/media](docs/media).
