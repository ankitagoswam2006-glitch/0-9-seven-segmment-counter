module clock_divider #(
    parameter integer CLK_FREQ_HZ = 50_000_000
) (
    input  wire clk,
    input  wire reset,
    output wire tick
);
    reg [31:0] div_count;

    // The counter uses this as a clock enable, not as a new clock.
    assign tick = (div_count == CLK_FREQ_HZ - 1);

    always @(posedge clk or posedge reset) begin
        if (reset)
            div_count <= 32'd0;
        else if (tick)
            div_count <= 32'd0;
        else
            div_count <= div_count + 1'b1;
    end
endmodule
