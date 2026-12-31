`timescale 1ns/1ps
module sequence_detector_1011_tb;
    reg clk;
    reg reset;
    reg din;
    wire detected;
    sequence_detector_1011 DUT (
        .clk(clk),
        .reset(reset),
        .din(din),
        .detected(detected)
    );
    always #5 clk = ~clk;
    task send_bit;
        input bit_value;
        begin
            din = bit_value;
            @(posedge clk);
            #1;
            $display("Input=%b | Detected=%b", din, detected);
        end
    endtask
    initial
    begin
        clk = 0;
        reset = 1;
        din = 0;
        #10 reset = 0;
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        #20 $finish;
    end
endmodule