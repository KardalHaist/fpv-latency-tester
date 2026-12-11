module stage1_blink (
    input        CLOCK_50,
    input  [0:0] KEY,
    output [1:0] LEDR,
    output [0:0] GPIO_0          // header pin 1
);
    reg [25:0] div = 0;
    reg        led = 0;

    always @(posedge CLOCK_50) begin
        if (div == 26'd49_999_999) begin   // 50M cycles = 1 s
            div <= 0;
            led <= ~led;
        end else
            div <= div + 1'b1;
    end

    assign LEDR[0]   = led;      // blinks: 1 s on, 1 s off
    assign LEDR[1]   = ~KEY[0];  // lit while KEY0 is held
    assign GPIO_0[0] = led;      // breadboard LED, same blink
endmodule