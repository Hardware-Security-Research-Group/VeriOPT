// Step 1: Declare the Module
module TopModule(
    input a,     // Step 2: Define input 'a'
    input b,     // Step 2: Define input 'b'
    input sel,   // Step 2: Define input 'sel'
    output out   // Step 2: Define output 'out'
);

// Step 3: Implement Multiplexer Logic
// Use a continuous assignment statement for the multiplexer
assign out = (sel == 1'b0) ? a : b;

// Step 4: End the Module
endmodule