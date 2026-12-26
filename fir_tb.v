`timescale 1ns / 1ps

module fir_tb;
    reg clk = 0, rst = 1, in_valid = 0;
    reg signed [15:0] din = 0;
    wire out_valid;
    wire signed [15:0] dout;
    reg signed [15:0] xin [0:255], yexp [0:255];
    integer i, n = 0, errors = 0;

    fir dut (.clk(clk), .rst(rst), .in_valid(in_valid), .din(din),
             .out_valid(out_valid), .dout(dout));

    always #5 clk = ~clk;

    always @(negedge clk)
        if (out_valid) begin
            if (dout !== yexp[n]) errors = errors + 1;
            n = n + 1;
        end

    initial begin
        $readmemh("input.hex", xin);
        $readmemh("expected.hex", yexp);
        repeat (3) @(negedge clk);
        rst = 0;
        for (i = 0; i < 256; i = i + 1) begin
            din = xin[i]; in_valid = 1;
            @(negedge clk);
        end
        in_valid = 0;
        repeat (10) @(negedge clk);
        if (errors == 0 && n == 256) $display("PASS: all 256 outputs match Python");
        else $display("FAIL: %0d errors, %0d outputs", errors, n);
        $finish;
    end
endmodule