module alu_8bit_tb;

    reg [7:0] A, B;
    reg [2:0] OP;

    wire [7:0] Y;
    wire Carry;
    alu_8bit uut (
        .A(A),
        .B(B),
        .OP(OP),
        .Y(Y),
        .Carry(Carry)
    );

    initial
    begin
        $dumpfile("alu_wave.vcd");
$dumpvars(0, alu_8bit_tb);
        $monitor("Time=%0t | OP=%b | A=%d | B=%d | Y=%d | Carry=%b",
                 $time, OP, A, B, Y, Carry);
        A = 10; B = 5; OP = 3'b000;
        #10;
        A = 10; B = 5; OP = 3'b001;
        #10;
        A = 8'b10101010; B = 8'b11001100; OP = 3'b010;
        #10;
        A = 8'b10101010; B = 8'b11001100; OP = 3'b011;
        #10;
        A = 8'b10101010; B = 8'b11001100; OP = 3'b100;
        #10;
        A = 8'b10101010; OP = 3'b101;
        #10;
        A = 8'b00000101; OP = 3'b110;
        #10;
        A = 8'b00001010; OP = 3'b111;
        #10;
        A = 8'b11111111; B = 8'b00000001; OP = 3'b000;
        #10;

        $finish;
    end

endmodule