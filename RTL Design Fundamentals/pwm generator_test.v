`timescale 1ns/1ps
module pwm_generator_tb;
    reg clk;
    reg reset;
    reg [7:0] duty_cycle;
    wire pwm_out;
    pwm_generator DUT (
        .clk(clk),
        .reset(reset),
        .duty_cycle(duty_cycle),
        .pwm_out(pwm_out)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        reset = 1;
        duty_cycle = 8'd64;
        #20 reset = 0;
        #2600 duty_cycle = 8'd128;
        #2600 duty_cycle = 8'd192;
        #2600 duty_cycle = 8'd255;
        #2600 duty_cycle = 8'd0;
        #2600;
         $finish;
    end
    initial
    begin
        $monitor(
            "Time=%0t | Duty Cycle=%0d | PWM=%b",
            $time, duty_cycle, pwm_out
        );
    end
endmodule