`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/28/2025 10:04:56 AM
// Design Name: 
// Module Name: Mealy_NO_1011_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Mealy_NO_1011_tb();
reg din,rst,clk;
wire dout;
Mealy_NO_1011 p(dout,din,rst,clk);
always #10 clk =!clk;
initial begin
clk=0;
rst=1;
din=1;
#20 rst = 0; din = 1;
#20 din=0;
#20 din=1;
#20 din=0;
#20 din=1;
#20 din=1;
#20 din=0;
#20 din=1;
#20 din=1;
#20 din=0;
#20 din=1;
#20 din=0;
#20 din=1;
#20 din=1;
#20 din=0;
end
endmodule
