`timescale 1ns/1ps
module digital_clock_tb;
    reg clk;
    reg reset;
    wire [5:0] seconds;
    wire [5:0] minutes;
    wire [4:0] hours;
    digital_clock #(.DIVISOR(4)) 
    DUT (
        .clk(clk),
        .reset(reset),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        #10 reset = 0;
         #7000;
         $finish;
    end
    initial
    begin
        $monitor(
            "Time=%0t | %0d:%0d:%0d",
            $time, hours, minutes, seconds
        );
    end
endmodule