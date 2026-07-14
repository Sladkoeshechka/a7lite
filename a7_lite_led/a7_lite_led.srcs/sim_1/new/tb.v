`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/13/2026 04:54:54 PM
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


module tb;
    reg clk;
    reg rst_n;
    wire o_led;

    led dut (
        .clk(clk),
        .rst_n(rst_n),
        .o_led(o_led)
    );

    initial begin
        clk <= 0;

        forever begin
            #10;
            clk =~ clk;
        end
    end

    initial begin
        #1;
        rst_n = 1;
        #1;
        rst_n = 0;
        #1;
        rst_n = 1;
    end

    initial begin
      repeat (10) begin
        @(o_led);        
      end
      $finish();
    end
endmodule
