`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/28/2025 09:40:46 AM
// Design Name: 
// Module Name: Mealy_NO_1011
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


module Mealy_NO_1011(
    output reg dout,
    input din,
    input rst,
    input clk
    );
    reg [1:0]state;
    parameter S0=2'b00, S1=2'b01, S2=2'b10, S3=2'b11;
    initial begin dout=0; end 
    always @(posedge clk)begin
    if(rst)begin
    state<=S0;
    dout<=0;
    end
    else
    case(state)
    S0:begin state<=din==1?S1:S0; dout<=0; end
    S1:begin state<=din==1?S1:S2; dout<=0; end
    S2:begin state<=din==1?S3:S0; dout<=0; end
    S3:begin
       if(din==1)begin
       state<=S0;
       dout<=1; end
       else
       state<=S2;
     end
    default: state<=S0;
  endcase
 end
endmodule
