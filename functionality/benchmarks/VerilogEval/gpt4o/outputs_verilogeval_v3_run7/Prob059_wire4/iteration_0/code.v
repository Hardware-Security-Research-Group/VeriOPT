module TopModule (
    input  a, // Step 1b: Define input port 'a'
    input  b, // Step 1b: Define input port 'b'
    input  c, // Step 1b: Define input port 'c'
    output w, // Step 1c: Define output port 'w'
    output x, // Step 1c: Define output port 'x'
    output y, // Step 1c: Define output port 'y'
    output z  // Step 1c: Define output port 'z'
);

    // Step 2a: Connect input 'a' directly to output 'w'
    assign w = a;

    // Step 2b: Connect input 'b' directly to outputs 'x' and 'y'
    assign x = b;
    assign y = b;

    // Step 2c: Connect input 'c' directly to output 'z'
    assign z = c;

endmodule