// Step 1: Module Declaration
module TopModule (
    input in1,     // Input port in1
    input in2,     // Input port in2
    output out     // Output port out
);

// Step 2: Internal Signal Declaration
wire in2_not;     // Internal wire to hold the inverted value of in2

// Step 3: Inversion of in2
assign in2_not = ~in2; // Use NOT gate to invert in2

// Step 4: AND Operation
assign out = in1 & in2_not; // AND gate with in1 and inverted in2

// Step 5: Output Assignment
// The result of the AND operation is directly assigned to the output port out

endmodule