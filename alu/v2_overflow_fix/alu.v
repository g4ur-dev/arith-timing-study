module alu #(parameter N = 8)
            (input [N-1 : 0] a , b ,
             input [2 : 0] f,
             output reg [N-1 : 0] o,
             output cout);

    wire [N-1 : 0] orout , andout , addout , bitexout , bfinal;
    assign bfinal = f[2] ? ~b : b;
    //now assigning the wires for the combinational AND and OR
    assign orout = a | bfinal;
    assign andout = a & bfinal;
    //now working on the adder
    assign {cout , addout} = a + bfinal + f[2];
    //add_overflow is the flag checking overflow for the signed addition/subtraction
    wire add_overflow = (a[N-1] == bfinal[N-1]) & (a[N-1] != addout[N-1]);
    wire slt_bit = add_overflow ? ~addout[N-1] : addout[N-1];
    assign bitexout = {{(N-1){1'b0}} , slt_bit};
    always @(*)
        case (f[1:0])
            2'b00 :  o = andout;
            2'b01 :  o = orout;
            2'b10 :  o = addout;
            2'b11 : if(f[2]) o = bitexout;
                    else o = {N{1'b0}};
            default : o = {N{1'b0}};
        endcase
endmodule
