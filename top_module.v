module top_module #(
    parameter integer CLK_FREQ_HZ = 50_000_000
) (
    input  wire       clk,
    input  wire       reset,   // active-high reset
    output wire [6:0] seg      // {a,b,c,d,e,f,g}, active-low
);
    wire tick;
    wire [3:0] count;

    clock_divider #(
        .CLK_FREQ_HZ(CLK_FREQ_HZ)
    ) u_clock_divider (
        .clk   (clk),
        .reset (reset),
        .tick  (tick)
    );

    decade_counter u_decade_counter (
        .clk    (clk),
        .reset  (reset),
        .enable (tick),
        .count  (count)
    );

    seven_segment_decoder u_seven_segment_decoder (
        .bcd (count),
        .seg (seg)
    );
endmodule
