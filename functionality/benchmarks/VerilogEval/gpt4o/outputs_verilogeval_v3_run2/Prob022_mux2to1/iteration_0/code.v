// Step 1: Module Declaration
module TopModule (
    input a,     // Step 2: Input port 'a' declaration
    input b,     // Step 2: Input port 'b' declaration
    input sel,   // Step 2: Input port 'sel' declaration
    output out   // Step 2: Output port 'out' declaration
);

// Step 3: Multiplexer Logic
// Implement the 2-to-1 multiplexer logic using an assign statement
assign out = (sel == 1'b0) ? a : b;

// Step 4: End Module
endmodule