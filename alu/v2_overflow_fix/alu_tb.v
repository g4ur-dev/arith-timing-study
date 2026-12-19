module alu_tb();
    reg [3:0] a, b;
    reg [2:0] f;
    wire [3:0] o;
    wire cout;
    wire signed [3:0] sa = a;
    wire signed [3:0] sb = b;
    alu #(.N(4)) dut (.a(a), .b(b), .f(f), .o(o), .cout(cout));
    initial begin
        $dumpfile("build/alu.vcd");
        $dumpvars(0, alu_tb);
        $monitor("t=%0t | f=%b | a=%b (%0d) | b=%b (%0d) | o=%b | cout=%b", $time, f, a, sa, b, sb, o, cout);
        a = 4'b0111; b = 4'b0110;
        f = 3'b000; #10;
        f = 3'b001; #10;
        f = 3'b010; #10;
        f = 3'b011; #10;
        f = 3'b100; #10;
        f = 3'b101; #10;
        f = 3'b110; #10;
        // passing case for slt (true)
        a = 4'b0011; b = 4'b0101; f = 3'b111; #10;
        // passing case for slt (false)
        a = 4'b0101; b = 4'b0011; f = 3'b111; #10;
        // failing case for slt (underflow)
        a = 4'b1000; b = 4'b0001; f = 3'b111; #10;
        // failing case for slt (overflow)
        a = 4'b0111; b = 4'b1111; f = 3'b111; #10;
        $finish;
    end
endmodule