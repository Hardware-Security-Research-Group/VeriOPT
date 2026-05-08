// Full Adder module to be used in TopModule
module FullAdder (
    input A,          // 1-bit input A
    input B,          // 1-bit input B
    input Cin,        // 1-bit carry-in
    output Sum,       // 1-bit sum output
    output Cout       // 1-bit carry-out
);
    // Full Adder Logic
    assign Sum = A ^ B ^ Cin;         // Sum = A XOR B XOR Cin
    assign Cout = (A & B) | (B & Cin) | (Cin & A); // Cout = (A AND B) OR (B AND Cin) OR (Cin AND A)
endmodule

// TopModule: 4-bit adder using Full Adders
module TopModule (
    input [3:0] x,   // 4-bit input x
    input [3:0] y,   // 4-bit input y
    output [4:0] sum // 5-bit output sum (includes overflow bit)
);

    // Step 2: Declare internal carry wires
    wire [3:0] carry; // Internal carry wires

    // Step 3 & 4: Instantiate Full Adders and connect them
    FullAdder fa0 (
        .A(x[0]),
        .B(y[0]),
        .Cin(1'b0),  // First full adder, Cin is 0
        .Sum(sum[0]),
        .Cout(carry[0])
    );

    FullAdder fa1 (
        .A(x[1]),
        .B(y[1]),
        .Cin(carry[0]),
        .Sum(sum[1]),
        .Cout(carry[1])
    );

    FullAdder fa2 (
        .A(x[2]),
        .B(y[2]),
        .Cin(carry[1]),
        .Sum(sum[2]),
        .Cout(carry[2])
    );

    FullAdder fa3 (
        .A(x[3]),
        .B(y[3]),
        .Cin(carry[2]),
        .Sum(sum[3]),
        .Cout(carry[3])
    );

    // Step 5: Assign the final carry-out to the sum[4] for overflow
    assign sum[4] = carry[3];

endmodule