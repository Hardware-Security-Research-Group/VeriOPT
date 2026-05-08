// Step 1: Design a 1-bit full adder
module full_adder_1bit(
    input a,
    input b,
    input Cin,
    output y,
    output Co
);
    // Implement the 1-bit full adder logic
    assign y = a ^ b ^ Cin;
    assign Co = (a & b) | (a & Cin) | (b & Cin);
endmodule

// Step 2: Design an 8-bit full adder
module full_adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Declare wires to connect the 1-bit full adders
    wire [7:0] carry;
    // Assign the carry-in of the first 1-bit full adder
    assign carry[0] = Cin;
    
    // Instantiate 8 1-bit full adders
    full_adder_1bit adder0(
        .a(a[0]),
        .b(b[0]),
        .Cin(carry[0]),
        .y(y[0]),
        .Co(carry[1])
    );
    full_adder_1bit adder1(
        .a(a[1]),
        .b(b[1]),
        .Cin(carry[1]),
        .y(y[1]),
        .Co(carry[2])
    );
    full_adder_1bit adder2(
        .a(a[2]),
        .b(b[2]),
        .Cin(carry[2]),
        .y(y[2]),
        .Co(carry[3])
    );
    full_adder_1bit adder3(
        .a(a[3]),
        .b(b[3]),
        .Cin(carry[3]),
        .y(y[3]),
        .Co(carry[4])
    );
    full_adder_1bit adder4(
        .a(a[4]),
        .b(b[4]),
        .Cin(carry[4]),
        .y(y[4]),
        .Co(carry[5])
    );
    full_adder_1bit adder5(
        .a(a[5]),
        .b(b[5]),
        .Cin(carry[5]),
        .y(y[5]),
        .Co(carry[6])
    );
    full_adder_1bit adder6(
        .a(a[6]),
        .b(b[6]),
        .Cin(carry[6]),
        .y(y[6]),
        .Co(carry[7])
    );
    full_adder_1bit adder7(
        .a(a[7]),
        .b(b[7]),
        .Cin(carry[7]),
        .y(y[7]),
        .Co(Co)
    );
endmodule

// Step 3: Design the 16-bit full adder
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Declare wires to connect the 8-bit full adders
    wire [7:0] y1;
    wire Co1;
    wire [7:0] y2;
    wire Co2;
    
    // Instantiate two 8-bit full adders
    full_adder_8bit adder1(
        .a(a[7:0]),
        .b(b[7:0]),
        .Cin(Cin),
        .y(y1),
        .Co(Co1)
    );
    full_adder_8bit adder2(
        .a(a[15:8]),
        .b(b[15:8]),
        .Cin(Co1),
        .y(y2),
        .Co(Co2)
    );
    
    // Assign the outputs of the 8-bit full adders to the output y
    assign y[7:0] = y1;
    assign y[15:8] = y2;
    assign Co = Co2;
endmodule