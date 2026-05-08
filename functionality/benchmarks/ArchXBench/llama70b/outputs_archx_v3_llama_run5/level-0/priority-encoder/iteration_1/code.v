// Step 1: Determine the priority of each input
// The priority of each input is determined by its position in the input vector in[3:0]
module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, // Fix: Changed output type from wire to reg
    output reg valid // Fix: Changed output type from wire to reg
);

// Step 2: Implement the logic to detect the highest-priority active input
// Use a series of conditional statements to check each input in order of priority
// Step 2.1: Check if in[3] is high
// If in[3] is high, then it is the highest-priority active input, and its index should be output
// Step 2.2: Check if in[2] is high (if in[3] is low)
// Step 2.3: Check if in[1] is high (if in[3] and in[2] are low)
// Step 2.4: Check if in[0] is high (if in[3], in[2], and in[1] are low)
always @(*) begin
    // Initialize out and valid to default values
    out = 2'b00;
    valid = 1'b0;

    // Step 3: Implement the logic to output the index of the highest-priority active input
    // Use a binary encoder to convert the index of the highest-priority active input into a 2-bit binary output out[1:0]
    if (in[3]) begin
        // If in[3] is high, then output out[1:0] = 2'b11
        out = 2'b11;
        valid = 1'b1;
    end else if (in[2]) begin
        // If in[2] is high, then output out[1:0] = 2'b10
        out = 2'b10;
        valid = 1'b1;
    end else if (in[1]) begin
        // If in[1] is high, then output out[1:0] = 2'b01
        out = 2'b01;
        valid = 1'b1;
    end else if (in[0]) begin
        // If in[0] is high, then output out[1:0] = 2'b00
        out = 2'b00;
        valid = 1'b1;
    end else begin
        // If none of the inputs are high, then output valid = 0
        valid = 1'b0;
    end
end

// No need to implement Step 4 explicitly, as it is handled in the above always block
// Step 5: Combine the logic into a single module
// This is already done in the above code

endmodule