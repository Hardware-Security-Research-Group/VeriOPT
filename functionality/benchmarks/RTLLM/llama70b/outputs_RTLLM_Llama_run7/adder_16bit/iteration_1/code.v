// Step 1: Design the 8-bit full adder module
// Fix 1: Correctly calculate the carry-out output
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Fix 1.1: Use the built-in addition operator to calculate the sum and carry-out
    assign {Co, y} = a + b + Cin; // Fix: Correctly calculate the carry-out output
endmodule

// Step 2: Design the 16-bit full adder module
// Fix 2: Use the corrected 8-bit full adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Step 2.1: Declare the wires for the lower and upper 8-bit sums and carry-outs
    wire [7:0] lower_sum;
    wire lower_cout;
    wire [7:0] upper_sum;
    wire upper_cout;

    // Step 2.2: Instantiate the 8-bit adder for the lower 8 bits
    // Fix 2.1: Use the corrected 8-bit full adder module
    adder_8bit uut_lower(
        .a(a[7:0]),  // Step 2.2.1: Connect the lower 8 bits of a to the 8-bit adder
        .b(b[7:0]),  // Step 2.2.1: Connect the lower 8 bits of b to the 8-bit adder
        .Cin(Cin),   // Step 2.2.1: Connect the carry-in input to the 8-bit adder
        .y(lower_sum),// Step 2.2.2: Connect the output of the 8-bit adder to the lower_sum wire
        .Co(lower_cout)// Step 2.2.2: Connect the carry-out output of the 8-bit adder to the lower_cout wire
    );

    // Step 2.3: Instantiate the 8-bit adder for the upper 8 bits
    // Fix 2.2: Use the corrected 8-bit full adder module
    adder_8bit uut_upper(
        .a(a[15:8]), // Step 2.3.1: Connect the upper 8 bits of a to the 8-bit adder
        .b(b[15:8]), // Step 2.3.1: Connect the upper 8 bits of b to the 8-bit adder
        .Cin(lower_cout),// Step 2.3.1: Connect the carry-out from the lower 8-bit adder to the 8-bit adder
        .y(upper_sum),  // Step 2.3.2: Connect the output of the 8-bit adder to the upper_sum wire
        .Co(upper_cout) // Step 2.3.2: Connect the carry-out output of the 8-bit adder to the upper_cout wire
    );

    // Step 2.4: Assign the outputs of the 16-bit full adder
    assign y[7:0] = lower_sum; // Step 2.4.1: Assign the lower 8 bits of the output to the lower_sum wire
    assign y[15:8] = upper_sum; // Step 2.4.2: Assign the upper 8 bits of the output to the upper_sum wire
    assign Co = upper_cout;     // Step 2.4.3: Assign the carry-out output to the upper_cout wire
endmodule