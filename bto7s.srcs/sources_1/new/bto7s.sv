`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 07/04/2026 11:14:52 AM
// Design Name: 
// Module Name: bto7s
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

`default_nettype none
module bto7s(
        input wire logic clk,
        input wire btn,
        output logic [6:0] seg,
        output logic [3:0] an,
        output logic dp
        );
        
        logic [3:0] x;
        
        initial
         x = 4'd0;
        
        assign an = 4'b1110;
        assign dp = 1'b0;

        // array of bits that are "one hot" with numbers 0 through 15
        // make your products:
        logic [15:0] num;
        assign num[0] = ~x[3] && ~x[2] && ~x[1] && ~x[0];
        assign num[1] = ~x[3] && ~x[2] && ~x[1] && x[0];
        assign num[2] = x == 4'd2;
        assign num[3] = x == 4'd3;
        assign num[4] = x == 4'd4;
        assign num[5] = x == 4'd5;
        assign num[6] = x == 4'd6;
        assign num[7] = x == 4'd7;
        assign num[8] = x == 4'd8;
        assign num[9] = x == 4'd9;
        assign num[10] = x == 4'd10; 
        assign num[11] = x == 4'd11;
        assign num[12] = x == 4'd12;
        assign num[13] = x == 4'd13;
        assign num[14] = x == 4'd14;
        assign num[15] = x == 4'd15;

        //now make your sum:
        /* assign the seven output segments, a through g, using a "sum of products"
         * approach and the diagram above.
         */
        assign seg[0] = ~(num[0] || num[2] || num[3] || num[5] || num[6] || num[7] || num[8] || num[9] || num[10] || num[12] ||num[14] || num[15]);
        assign seg[1] = ~(num[0] || num[1] || num[2] || num[3] || num[4] || num[7] || num[8] || num[9] || num[10] || num[13]);
        assign seg[2] = ~(num[0] || num[1] || num [3] || num[4] || num[5] || num[6] || num[7] || num[8] || num[9] || num[10] || num[11] || num[13]);
        assign seg[3] = ~(num[0] || num [2] || num[3] || num[5] || num[6] || num[8] || num[9] || num[11] || num[12] || num[13] || num [14]);
        assign seg[4] = ~(num[0] ||  num[2] || num[6] || num[8] ||num[10] || num[11] || num[12] || num[13] || num[14] || num[15]);
        assign seg[5] = ~(num[0] || num[4] || num[5] || num[6] || num[8] || num[9] || num[10] || num [11] || num[12] || num[14] || num[15]);
        assign seg[6] = ~(num[2] || num[3] || num[4] || num[5] || num[6] || num[8] || num[9] || num[10] || num[11] || num[13] || num[14] || num[15]); 
        
        logic sig_0;
        debounce db_0   (.clk, .in(btn), .out(), .on_up(sig_0));
        
        always_ff @(posedge clk) begin
            if(sig_0) begin 
                x = x + 1;
            end
        end
         
endmodule
