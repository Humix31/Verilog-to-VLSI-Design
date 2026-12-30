module digital_clock #(
    parameter DIVISOR = 50_000_000)
(
    input wire clk,
    input wire reset,
    output reg [5:0] seconds,
    output reg [5:0] minutes,
    output reg [4:0] hours
);
    reg [31:0] counter;
    always @(posedge clk or posedge reset)
    begin
        if (reset)
        begin
            counter <= 0;
            seconds <= 0;
            minutes <= 0;
            hours   <= 0;
        end
        else
        begin
            if (counter == DIVISOR - 1)
            begin
                counter <= 0;
                if (seconds == 59)
                begin
                    seconds <= 0;
                    if (minutes == 59)
                    begin
                        minutes <= 0;
                        if (hours == 23)
                            hours <= 0;
                        else
                            hours <= hours + 1;
                    end
                    else
                        minutes <= minutes + 1;
                end
                else
                    seconds <= seconds + 1;
            end
            else
                counter <= counter + 1;
        end
    end
endmodule