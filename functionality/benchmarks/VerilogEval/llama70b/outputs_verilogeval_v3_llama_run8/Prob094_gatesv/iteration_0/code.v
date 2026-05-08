module TopModule(
    input [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 1: Output Vector Declaration
// Declare output vectors with the same width as the input vector
reg [3:0] out_both;
reg [3:0] out_any;
reg [3:0] out_different;

// Step 2: Bitwise Operations for out_both
// Perform bitwise AND operation for each bit with its neighbor to the left
always @(*) begin
    // Iterate through the input vector from MSB to second MSB
    out_both[3] = 1'b0; // Default value for out_both[3]
    out_both[2] = in[2] & in[3]; // out_both[2] = in[2] AND in[3]
    out_both[1] = in[1] & in[2]; // out_both[1] = in[1] AND in[2]
    out_both[0] = in[0] & in[1]; // out_both[0] = in[0] AND in[1]
end

// Step 3: Bitwise Operations for out_any
// Perform bitwise OR operation for each bit with its neighbor to the right
always @(*) begin
    // Iterate through the input vector from LSB to second MSB
    out_any[0] = in[0]; // Default value for out_any[0]
    out_any[1] = in[1] | in[0]; // out_any[1] = in[1] OR in[0]
    out_any[2] = in[2] | in[1]; // out_any[2] = in[2] OR in[1]
    out_any[3] = in[3] | in[2]; // out_any[3] = in[3] OR in[2]
end

// Step 4: Bitwise Operations for out_different
// Perform bitwise XOR operation for each bit with its neighbor to the left
always @(*) begin
    // Iterate through the input vector from MSB to LSB
    out_different[3] = in[3] ^ in[0]; // out_different[3] = in[3] XOR in[0] (wrap around)
    out_different[2] = in[2] ^ in[3]; // out_different[2] = in[2] XOR in[3]
    out_different[1] = in[1] ^ in[2]; // out_different[1] = in[1] XOR in[2]
    out_different[0] = in[0] ^ in[1]; // out_different[0] = in[0] XOR in[1]
end

endmodule