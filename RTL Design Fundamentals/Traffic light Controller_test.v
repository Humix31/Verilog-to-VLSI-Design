`timescale 1ns/1ps
module traffic_light_controller_tb;
reg clk;
reg reset;
wire red;
wire green;
wire yellow;
traffic_light_controller DUT (
        .clk(clk),
        .reset(reset),
        .red(red),
        .green(green),
        .yellow(yellow)
);
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        #10 reset = 0;
        #100;
        $finish;
    end
    initial
    begin
        $monitor(
            "Time=%0t | RED=%b GREEN=%b YELLOW=%b",
            $time, red, green, yellow
        );
    end
endmodule