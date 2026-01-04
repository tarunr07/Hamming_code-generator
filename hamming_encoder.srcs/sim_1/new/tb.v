`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/04/2026 06:58:15 PM
// Design Name: 
// Module Name: tb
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


module tb(

    );

    reg[3:0] data_in;
    wire [6:0] data_out;
    wire [3:0] data_out_decoder;
    wire [2:0] error_pos;
    wire errdet;
    wire [6:0] corr_code;
    wire [6:0] data_out_temp;
    assign data_out_temp=data_out+1'b1;

    hamming_code tob(data_in,data_out);
    hamming_decoder tob2(data_out_temp,data_out_decoder,error_pos, errdet, corr_code);

    initial begin
        data_in=4'b1101;
        #1;
        $display("The value of data_out is %b",data_out);
        #10;
        $display("data received is %b",data_out_temp);
        $display("The value of error pos is %b",error_pos);
        $display("corrected code from decoder is %b",corr_code);
    end
endmodule
