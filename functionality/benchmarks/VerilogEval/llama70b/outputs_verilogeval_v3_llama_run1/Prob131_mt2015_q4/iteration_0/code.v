// Step 5: Define Module A
module ModuleA(
    input x,
    input y,
    output z
);
    // Implement Module A using a combinational logic circuit that matches the boolean function
    assign z = (x ^ y) & x;
endmodule

// Step 5: Define Module B
module ModuleB(
    input x,
    input y,
    output z
);
    // Implement Module B using a combinational logic circuit that matches the simulation waveform
    assign z = ~(x & ~y);
endmodule

// Step 1: Define the Module Interface
module TopModule(
    input x,
    input y,
    output z
);

// Step 2: Instantiate Submodules
ModuleA A1(
    .x(x), // Connect input x to Module A1
    .y(y), // Connect input y to Module A1
    .z(A1_z) // Output of Module A1
);
ModuleB B1(
    .x(x), // Connect input x to Module B1
    .y(y), // Connect input y to Module B1
    .z(B1_z) // Output of Module B1
);
ModuleA A2(
    .x(x), // Connect input x to Module A2
    .y(y), // Connect input y to Module A2
    .z(A2_z) // Output of Module A2
);
ModuleB B2(
    .x(x), // Connect input x to Module B2
    .y(y), // Connect input y to Module B2
    .z(B2_z) // Output of Module B2
);

// Step 3: Connect Submodule Outputs to Gates
wire OR1_z; // Output of OR gate
assign OR1_z = A1_z | B1_z; // Connect outputs of A1 and B1 to OR gate
wire AND1_z; // Output of AND gate
assign AND1_z = A2_z & B2_z; // Connect outputs of A2 and B2 to AND gate

// Step 4: Connect Gate Outputs to XOR
assign z = OR1_z ^ AND1_z; // Connect outputs of OR and AND gates to XOR gate

endmodule