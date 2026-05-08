// Step 1: Understand the Problem and Requirements
// Review the problem statement and design constraints to ensure a clear understanding of the requirements.
// Identify the inputs, outputs, and expected behavior of the binary encoder.

module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out
);
    // Step 2: Determine the Logic Structure
    // Since the encoder assumes only one input is high at a time, we can use a simple priority-based approach to determine the output.
    // We will use a series of conditional statements to check for the highest active input and output the corresponding binary index.

    // Step 3: Implement the priority-based logic
    // Start by checking the highest input (in[7]) and output the corresponding binary index (out[2:0] = 3'b111) if it is high.
    // Continue checking the remaining inputs in descending order (in[6], in[5],..., in[0]) and output the corresponding binary index if an input is high.
    // If no input is high or more than one input is high, output 0 on all output bits (out[2:0] = 3'b000).
    always @(*) begin
        // Step 4: Handle invalid input conditions
        // If the input vector has no bits set or more than one bit set, drive the outputs to 0.
        // If any input bit is X or Z, propagate the X or Z through to the corresponding output bits.
        // Fix: Check for unknown inputs
        if ($isunknown(in)) begin
            out = 3'bx; // Handle unknown inputs by setting output to unknown
        end else if ($countones(in) > 1) begin
            // Fix: Check for more than one input bit set
            out = 3'b000; // More than one input is high, output 0
        end else if ($countones(in) == 0) begin
            // Fix: Check for no input bits set
            out = 3'b000; // No input is high, output 0
        end else begin
            // Check for the highest active input and output the corresponding binary index
            if (in[7]) out = 3'b111; // in[7] is high, output 3'b111
            else if (in[6]) out = 3'b110; // in[6] is high, output 3'b110
            else if (in[5]) out = 3'b101; // in[5] is high, output 3'b101
            else if (in[4]) out = 3'b100; // in[4] is high, output 3'b100
            else if (in[3]) out = 3'b011; // in[3] is high, output 3'b011
            else if (in[2]) out = 3'b010; // in[2] is high, output 3'b010
            else if (in[1]) out = 3'b001; // in[1] is high, output 3'b001
            else if (in[0]) out = 3'b000; // in[0] is high, output 3'b000
        end
    end
    // Step 5: Implement the Verilog Module
    // Write the Verilog code for the binary encoder using the planned logic structure and implementation steps.
    // Ensure the module has the correct input and output ports (in[7:0] and out[2:0]) and uses purely combinational logic.
endmodule