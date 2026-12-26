`timescale 1ns / 1ps

module fir (
    input  wire               clk,
    input  wire               rst,
    input  wire               in_valid,
    input  wire signed [15:0] din,
    output reg                out_valid,
    output reg  signed [15:0] dout
);
    reg signed [15:0] h [0:15];          // coefficients
    reg signed [15:0] x [0:15];          // delay line
    reg signed [31:0] p [0:15];          // products
    reg signed [35:0] s [0:3];           // partial sums
    reg v1, v2, v3;
    integer i;

        initial begin
        h[0]  = -42;   h[1]  = -177;  h[2]  = -406;  h[3]  = -352;
        h[4]  = 669;   h[5]  = 2961;  h[6]  = 5846;  h[7]  = 7885;
        h[8]  = 7885;  h[9]  = 5846;  h[10] = 2961;  h[11] = 669;
        h[12] = -352;  h[13] = -406;  h[14] = -177;  h[15] = -42;
    end

    wire signed [35:0] total = s[0] + s[1] + s[2] + s[3];

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 16; i = i + 1) x[i] <= 0;
            v1 <= 0; v2 <= 0; v3 <= 0; out_valid <= 0; dout <= 0;
        end else begin
            if (in_valid) begin                       // stage 1: shift
                x[0] <= din;
                for (i = 1; i < 16; i = i + 1) x[i] <= x[i-1];
            end
            for (i = 0; i < 16; i = i + 1)            // stage 2: multiply
                p[i] <= x[i] * h[i];
            for (i = 0; i < 4; i = i + 1)             // stage 3: partial sums
                s[i] <= p[4*i] + p[4*i+1] + p[4*i+2] + p[4*i+3];
            dout <= total[30:15];                     // stage 4: output
            v1 <= in_valid; v2 <= v1; v3 <= v2; out_valid <= v3;
        end
    end
endmodule