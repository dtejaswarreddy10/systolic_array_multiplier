`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/09/2025 08:55:55 PM
// Design Name: 
// Module Name: matrix_multiplication_unit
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


module matrix_multiplication_unit_2x2 #(
    parameter data_width = 4,
    parameter acc_width = 16,
    parameter depth = 2,
    parameter size = 2
    )(
    
    input clk,
    input rst,
    input [(data_width*depth) - 1 : 0] array_1,
    input [(data_width*depth) - 1 : 0] array_2,
    output reg [(acc_width*size) - 1 : 0] output_array_row1,
    output reg [(acc_width*size) - 1 : 0] output_array_row2

    );
    
    wire [data_width - 1 : 0] a_out_11,a_out_12,a_out_21,a_out_22;
    wire [data_width - 1 : 0] b_out_11,b_out_12,b_out_21,b_out_22;
    wire [(data_width*depth*2) - 1 : 0] acc_result_11,acc_result_12,acc_result_21,acc_result_22;
    
    multiplication_and_accumulator_unit #(.data_width(data_width),.acc_width(acc_width)) MAU11(.clk(clk),.rst(rst),
    .a_in(array_1[3:0]),.b_in(array_2[3:0]),.a_out(a_out_11),.b_out(b_out_11),.acc_result(acc_result_11));
    
    multiplication_and_accumulator_unit #(.data_width(data_width),.acc_width(acc_width)) MAU12(.clk(clk),.rst(rst),
    .a_in(a_out_11),.b_in(array_2[7:4]),.a_out(a_out_12),.b_out(b_out_12),.acc_result(acc_result_12));
    
    

    multiplication_and_accumulator_unit #(.data_width(data_width),.acc_width(acc_width)) MAU21(.clk(clk),.rst(rst),
    .a_in(array_1[7:4]),.b_in(b_out_11),.a_out(a_out_21),.b_out(b_out_21),.acc_result(acc_result_21));
    
    multiplication_and_accumulator_unit #(.data_width(data_width),.acc_width(acc_width)) MAU22(.clk(clk),.rst(rst),
    .a_in(a_out_21),.b_in(b_out_12),.a_out(a_out_22),.b_out(b_out_22),.acc_result(acc_result_22));
    
    always @(posedge clk ) begin
        output_array_row1 <= {acc_result_12,acc_result_11};
        output_array_row2 <= {acc_result_22,acc_result_21};
    
    end
    
endmodule
