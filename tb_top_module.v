module tb_top_module;
    reg clk = 1'b0;
    reg reset = 1'b1;
    wire [6:0] seg;
    integer expected;
    integer i;

    // Small divider value makes simulation fast.
    top_module #(
        .CLK_FREQ_HZ(4)
    ) dut (
        .clk   (clk),
        .reset (reset),
        .seg   (seg)
    );

    always #5 clk = ~clk;

    initial begin
        // Apply reset.
        repeat (2) @(posedge clk);
        #1 reset = 1'b0;

        // Check 0 through 9 and then verify rollover to 0.
        for (i = 0; i < 11; i = i + 1) begin
            repeat (4) @(posedge clk);
            #1;
            expected = i % 10;

            if (dut.count !== expected[3:0]) begin
                $display("FAIL: expected count %0d, got %0d",
                         expected, dut.count);
                $fatal;
            end

            $display("PASS: count=%0d, seg=%b", dut.count, seg);
        end

        $display("All decade-counter tests passed.");
        $finish;
    end
endmodule
