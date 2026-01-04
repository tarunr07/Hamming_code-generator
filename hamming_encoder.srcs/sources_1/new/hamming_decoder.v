`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/04/2026 07:19:10 PM
// Design Name: 
// Module Name: hamming_decoder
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


module hamming_decoder(
    input [6:0] code_in, output [3:0] data_out, output [2:0] error_pos,
    output error_det, output [6:0] corr_code

    );

    wire d1,d2,d3,d4;
    wire p1,p2,p3;
    wire s1,s2,s3;
    reg [6:0] corr;
    wire syndrome;

    assign {d4,d3,d2,p3,d1,p2,p1}=code_in;

    assign s1=p1^d1^d2^d4;
    assign  s2=p2^d1^d3^d4;
    assign s3=p3^d2^d3^d4;
    assign syndrome ={s2,s2,s1};

    assign error_pos=syndrome;
    always @(*) begin
        corr=code_in;
        case(syndrome) 
            3'b000: corr=code_in;
            3'b001: corr=code_in^7'b0000001;
            3'b010: corr=code_in^7'b0000010;
            3'b011: corr=code_in^7'b0000100;
            3'b100: corr=code_in^7'b0001000;

            3'b101: corr=code_in^7'b0010000;
            3'b110: corr=code_in^7'b0100000;
            3'b111: corr=code_in^7'b1000000;
            
        
        endcase

        
    end


assign corr_code=corr;
assign data_out[0]= corr[2];
assign data_out[1]=corr[4];
assign data_out[2]=corr[5];
assign data_out[3]=corr[6];
endmodule
