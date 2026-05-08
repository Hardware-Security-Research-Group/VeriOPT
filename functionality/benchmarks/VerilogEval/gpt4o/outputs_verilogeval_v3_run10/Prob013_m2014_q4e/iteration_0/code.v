// Step 1: Module Declaration
module TopModule (
    input in1,    // Step 2: Input port declaration for in1
    input in2,    // Step 2: Input port declaration for in2
    output out    // Step 2: Output port declaration for out
);

// Step 3: Logic Implementation
// Implementing a 2-input NOR gate using the NOR operator
assign out = ~(in1 | in2);

// Step 4: End Module
endmodule