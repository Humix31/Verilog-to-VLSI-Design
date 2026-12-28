module cla_8bit_tb;
    reg [7:0] A;
    reg [7:0] B;
    reg Cin;
    wire [7:0] Sum;
    wire Cout;
    cla_8bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );
    initial
    begin
        $dumpfile("cla_8bit.vcd");
        $dumpvars(0, cla_8bit_tb);
        $monitor("Time=%0t | A=%d | B=%d | Cin=%b | Sum=%d | Cout=%b",
                 $time, A, B, Cin, Sum, Cout);
                 A = 10; B = 20; Cin = 0; #10;
                 A = 100; B = 50; Cin = 0; #10;
                 A = 255; B = 1; Cin = 0; #10;
                 A = 150; B = 100; Cin = 0; #10;
                 A = 200; B = 55; Cin = 1; #10;
                 A = 8'b11111111;
                 B = 8'b11111111;
        Cin = 1;#10
        $finish;
    end
endmodule