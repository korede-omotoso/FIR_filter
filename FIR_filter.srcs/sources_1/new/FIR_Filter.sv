`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/19/2025 07:02:11 PM
// Design Name: 
// Module Name: FIR_Filter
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


module FIR_Filter(input signed [16-1: 0] input_data, input clk, input rst, input enable, 
    output signed [31:0] output_data, output signed [16-1: 0] sampleT);
    
    parameter N1= 8, N2= 16, N3 = 32;
    
    wire signed [N1 - 1:0] b[0:7];
    
    // the coeffient for the is 1/8 = 0.125 which is 0001 0000
    assign b[0] = 8'b0001_0000;
    assign b[1] = 8'h10;
    assign b[2] = 8'h10;
    assign b[3] = 8'h10;
    assign b[4] = 8'h10;
    assign b[5] = 8'h10;
    assign b[6] = 8'h10;
    assign b[7] = 8'h10;
    
    //we need 2 temp reg to 1.) to store ouput data, and another to sample input data as we shift them
    // temp mreg to store output data
    reg signed [N3 - 1:0] output_data_reg;
    //temp reg to store sample data as we shift them
    reg signed [N2-1:0] sample [0:6];
    
    //the filter function
    assign output_data = b[0]*input_data+
                         b[1]*sample[0]+
                         b[2]*sample[1]+
                         b[3]*sample[2]+
                         b[4]*sample[3]+
                         b[5]*sample[4]+
                         b[6]*sample[5]+
                         b[7]*sample[6];
                         
    //using the clock we able to sample the     
    always @(posedge clk) begin
        if(rst) begin
            sample[0] <= 0;
            sample[1] <= 0;
            sample[2] <= 0;
            sample[3] <= 0;
            sample[4] <= 0;
            sample[5] <= 0;
            sample[6] <= 0;
            output_data_reg <=0;
        end else if(!rst && enable)begin
            sample[0] <= input_data;
            sample[1] <= sample[0];
            sample[2] <= sample[1];
            sample[3] <= sample[2];
            sample[4] <= sample[3];
            sample[5] <= sample[4];
            sample[6] <= sample[5];
        end
    end
    
assign sampleT = sample[0];
endmodule
