`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/13/2026 04:06:42 PM
// Design Name: 
// Module Name: led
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


module led(
    input clk,
    input rst_n,
    output o_led
);
    reg led;
    assign o_led = led;

    localparam integer COUNTER_W = 32;
    localparam integer PERIOD = 25_000_000;

    reg [COUNTER_W -1:0] counter;
    
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            counter <= 0;
        end
        else begin
            if (counter >= PERIOD) begin
                counter <= 0;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            led <= 0;
        end
        else begin
            if (counter == PERIOD) begin
                led <= ~led;
            end
        end
    end

    ila_0 ila_0 (
        .clk(clk),
        .probe0(led),
        .probe1(counter)
    );
endmodule
