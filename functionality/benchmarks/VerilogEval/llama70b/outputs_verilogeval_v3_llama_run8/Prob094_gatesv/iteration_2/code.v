// Step 1: Output Vector Declaration
// Declare output vectors with the same width as the input vector
module TopModule(
    input [3:0] in,
    // Fix: Declare output ports as reg instead of wire
    output reg [3:0] out_both_dut,
    output reg [3:0] out_any_dut,
    output reg [3:0] out_different_dut
);

// Step 2: Bitwise Operations for out_both
// Perform bitwise AND operation for each bit with its neighbor to the left
always @(*) begin
    // Fix: Assign individual values to each bit of the vector
    // Iterate through the input vector from MSB to second MSB
    out_both_dut[3] = 1'b0; // Default value for out_both_dut[3]
    out_both_dut[2] = in[2] & in[3]; // out_both_dut[2] = in[2] AND in[3]
    out_both_dut[1] = in[1] & in[2]; // out_both_dut[1] = in[1] AND in[2]
    out_both_dut[0] = in[0] & in[1]; // out_both_dut[0] = in[0] AND in[1]
end

// Step 3: Bitwise Operations for out_any
// Perform bitwise OR operation for each bit with its neighbor to the right
always @(*) begin
    // Fix: Assign individual values to each bit of the vector
    // Iterate through the input vector from LSB to second MSB
    out_any_dut[0] = in[0]; // Default value for out_any_dut[0]
    out_any_dut[1] = in[1] | in[0]; // out_any_dut[1] = in[1] OR in[0]
    out_any_dut[2] = in[2] | in[1]; // out_any_dut[2] = in[2] OR in[1]
    out_any_dut[3] = in[3] | in[2]; // out_any_dut[3] = in[3] OR in[2]
end

// Step 4: Bitwise Operations for out_different
// Perform bitwise XOR operation for each bit with its neighbor to the left
always @(*) begin
    // Fix: Assign individual values to each bit of the vector
    // Iterate through the input vector from MSB to LSB
    out_different_dut[3] = in[3] ^ in[0]; // out_different_dut[3] = in[3] XOR in[0] (wrap around)
    out_different_dut[2] = in[2] ^ in[3]; // out_different_dut[2] = in[2] XOR in[3]
    out_different_dut[1] = in[1] ^ in[2]; // out_different_dut[1] = in[1] XOR in[2]
    out_different_dut[0] = in[0] ^ in[1]; // out_different_dut[0] = in[0] XOR in[1]
end

endmodule