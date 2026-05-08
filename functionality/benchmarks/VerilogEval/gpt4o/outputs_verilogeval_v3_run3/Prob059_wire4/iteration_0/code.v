// Step 1: Declare the Module
module TopModule (
    input  a,  // Step 2: Define input port 'a'
    input  b,  // Step 2: Define input port 'b'
    input  c,  // Step 2: Define input port 'c'
    output w,  // Step 2: Define output port 'w'
    output x,  // Step 2: Define output port 'x'
    output y,  // Step 2: Define output port 'y'
    output z   // Step 2: Define output port 'z'
);

// Step 3: Wire Connections
assign w = a;  // Connect input 'a' to output 'w'
assign x = b;  // Connect input 'b' to output 'x'
assign y = b;  // Connect input 'b' to output 'y'
assign z = c;  // Connect input 'c' to output 'z'

endmodule