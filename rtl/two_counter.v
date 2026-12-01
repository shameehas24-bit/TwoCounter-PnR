`timescale 1ns / 1ps
module two_counter (
    input clk,
    input rst,
    input test_clk,
    input edt_clk,
    input scan_en,
    input test_si0,
    input test_si1,
    output test_so0,
    output test_so1,
    input test_mode,
    input edt_update,
    output reg [249:0] counter1,
    output reg [249:0] counter2
);

always @(posedge clk) begin
    if (rst) begin
        counter1 <= 250'd0;
        counter2 <= 250'd0;
    end else begin
        counter1 <= counter1 + 1'b1;
        counter2 <= counter2 + 1'b1;
    end
end

endmodule
