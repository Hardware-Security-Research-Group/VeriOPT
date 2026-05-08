// Step 1: Define the Module Interface
module TopModule(
    input x,
    input y,
    output z
);

// Step 2: Implement Module A
// Define a submodule "ModuleA" that implements the boolean function z = (x^y) & x
module ModuleA(
    input x,
    input y,
    output z
);
    assign z = (x ^ y) & x; // Implement the boolean function
endmodule

// Step 3: Implement Module B
// Define a submodule "ModuleB" that matches the simulation waveform provided
module ModuleB(
    input x,
    input y,
    output z
);
    assign z = ~(x & ~y) & ~(~x & y); // Implement the logic required to produce the output "z"
endmodule

// Step 4: Instantiate Submodules
// Instantiate two instances of ModuleA (e.g., "A1" and "A2") and two instances of ModuleB (e.g., "B1" and "B2")
ModuleA A1(
    .x(x), // Connect input "x" to the first input of ModuleA instance A1
    .y(y), // Connect input "y" to the second input of ModuleA instance A1
    .z() // Output of ModuleA instance A1
);
ModuleA A2(
    .x(x), // Connect input "x" to the first input of ModuleA instance A2
    .y(y), // Connect input "y" to the second input of ModuleA instance A2
    .z() // Output of ModuleA instance A2
);
ModuleB B1(
    .x(x), // Connect input "x" to the first input of ModuleB instance B1
    .y(y), // Connect input "y" to the second input of ModuleB instance B1
    .z() // Output of ModuleB instance B1
);
ModuleB B2(
    .x(x), // Connect input "x" to the first input of ModuleB instance B2
    .y(y), // Connect input "y" to the second input of ModuleB instance B2
    .z() // Output of ModuleB instance B2
);

// Step 5: Connect Submodules to Gates
// Connect the output of the first ModuleA instance (A1) to a two-input OR gate, along with the output of the first ModuleB instance (B1)
wire or_out; // Output of the OR gate
assign or_out = A1.z | B1.z; // Connect the output of ModuleA instance A1 and ModuleB instance B1 to the OR gate

// Connect the output of the second ModuleA instance (A2) to a two-input AND gate, along with the output of the second ModuleB instance (B2)
wire and_out; // Output of the AND gate
assign and_out = A2.z & B2.z; // Connect the output of ModuleA instance A2 and ModuleB instance B2 to the AND gate

// Step 6: Connect Gates to XOR
// Connect the output of the OR gate to an XOR gate, along with the output of the AND gate
assign z = or_out ^ and_out; // Connect the output of the OR gate and the AND gate to the XOR gate

endmodule