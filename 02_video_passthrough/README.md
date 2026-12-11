# 02 Video passthrough

Terasic's DE1_SoC_TV demo (from the DE1-SoC rev.F/G System CD v5.1.3), copied unchanged as the base for the latency tester.
Camera (composite) -> ADV7180 -> FPGA -> VGA. Original code by Terasic.

Open `DE1_SoC_TV.qpf`, upgrade IP if Quartus asks, compile, program.

Note: VGA_Ctrl runs on TD_CLK27 (the decoder's clock), so the VGA output is locked to the video input.
