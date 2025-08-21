`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/19/2025 08:07:03 PM
// Design Name: 
// Module Name: FIR_Filter_TB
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


module FIR_Filter_TB;

    parameter N1= 8, N2= 16, N3 = 32;
    reg clk, enable, rst;
    reg [N2 - 1:0] input_data;
    reg [N2 - 1:0] data [99:0];
    
    wire [N3 - 1:0] output_data;
    
    wire [N2 - 1:0] sampleT;
    
    FIR_Filter DUT(.input_data(input_data), .output_data(output_data), .clk(clk), .rst(rst), .enable(enable), .sampleT(sampleT));
    
    integer k;// these will be used to read the data from the input file
    
    integer FILE1;// these will be used to create an output file 
    
    always #10 clk = ~ clk;
    
    initial begin
        clk = 0;
        k = 0;
        
        $readmemb ("input.data", data);
        
        FILE1 = $fopen("save_1.data", "w");
        #20
        rst = 1;
        #40
        rst = 0;
        enable = 1;
        input_data <= data[k];
        #10
        for ( k = 1; k < 100; k++) begin
            @(posedge clk);
            $fdisplay(FILE1, "%b" , output_data);
            input_data <= data[k];
            if (k ==99) $fclose(FILE1);
        end
    end
    
endmodule
