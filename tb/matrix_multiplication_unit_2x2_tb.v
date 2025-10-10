`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 10:26:03 PM
// Design Name: 
// Module Name: matrix_multiplication_unit_2x2_tb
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


module matrix_multiplication_unit_2x2_tb();
    
    reg clk= 0 ;
    reg rst;
    reg [7:0]a_array;
    reg [7:0]b_array;
    
    wire [15:0] output_array_row1;
    wire [15:0] output_array_row2;
    
    matrix_multiplication_unit_2x2 #(4,16,2,2) DUV(.clk(clk),.rst(rst),.array_1(a_array),
    .array_2(b_array),.output_array_row1(output_array_row1),.output_array_row2(output_array_row2));
    
    
    always #5 clk = clk + 1 ;
    
    
    initial begin
        #5 a_array = 8'h00;
           b_array = 8'h00;
           
        #35 a_array = 8'h0F;
            b_array = 8'h0F;
           
        #10 a_array = 8'hFF;
            b_array = 8'hFF;
           
        #10 a_array = 8'hF0;
            b_array = 8'hF0;
           
        #10 a_array = 8'h00;
            b_array = 8'h00;
    
    end 
    
    
    
    initial begin
        #5 rst = 1;
        #20 rst = 0;
    end 
       
endmodule
