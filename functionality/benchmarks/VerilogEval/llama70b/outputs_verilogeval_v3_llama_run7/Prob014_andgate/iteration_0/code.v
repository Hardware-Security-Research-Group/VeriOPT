module TopModule(
    input  a,
    input  b,
    output out
);

// Step 1: Module Declaration
// The module TopModule is declared with the specified interface.
// Input ports: a and b
// Output port: out

// Step 2: AND Gate Implementation
// Implement a 2-input AND gate using the a and b inputs.
// The output of the AND gate should be assigned to the out port.

// Step 3: Logic Implementation
// Use a simple logical AND operation to implement the AND gate.
// This can be done using a single line of code in Verilog.
assign out = a & b; // Logical AND operation

// Step 4: Finalize the Module
// Close the module declaration to finalize the implementation.
endmodule