/*

*/


module multiplication_and_accumulator_unit #( 
    parameter data_width = 4,
    parameter acc_width = 16)
(
input clk,
input rst,
input [data_width - 1 : 0] a_in,
input [data_width - 1 : 0] b_in,
output reg [data_width - 1 : 0] a_out,
output reg [data_width - 1 : 0] b_out,
output reg [acc_width - 1 : 0] acc_result
);

wire [acc_width - 1 : 0] product ;

always @(posedge clk or posedge rst )
begin
    if(rst) begin
        a_out      <= 0;
        b_out      <= 0;
        acc_result <= 0;
    end
    else begin
        a_out      <= a_in;
        b_out      <= b_in;
        acc_result <= acc_result + product;
    end 

end

assign product = a_in * b_in ;

endmodule
