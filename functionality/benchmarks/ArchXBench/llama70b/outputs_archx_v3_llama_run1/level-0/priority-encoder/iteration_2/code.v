// Step 1: Determine the Priority Encoding Logic
// The priority encoder should output the binary index of the highest-priority active input.

module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, // Fix: Changed out to reg to allow procedural assignments
    output reg valid // Fix: Changed valid to reg to allow procedural assignments
);

// Step 2: Implement the valid signal logic
// The valid signal should be high if any of the inputs are active.
always @(*) begin
    // Fix: Use always @(*) to update valid signal whenever in changes
    valid = (in[3] | in[2] | in[1] | in[0]); // Step 2: Implement OR operation across all inputs
end

// Step 3: Implement the output logic for each priority level
// For each priority level, check if the current input is active and none of the higher-priority inputs are active.
// If the condition is met, output the corresponding binary index.
// This can be achieved using a combination of AND and OR operations.
always @(in) begin
    // Fix: Replaced ternary operator with if-else statement to handle priority levels
    if (in[3]) begin // Highest priority
        out = 2'b11; // Output 11 for highest priority
    end else if (in[2]) begin // Next priority
        out = 2'b10; // Output 10 for next priority
    end else if (in[1]) begin // Next priority
        out = 2'b01; // Output 01 for next priority
    end else if (in[0]) begin // Lowest priority
        out = 2'b00; // Output 00 for lowest priority
    end else begin
        out = 2'b00; // Default output when no inputs are active
    end
end

// Step 4: Handle the case when no inputs are active
// If none of the inputs are active, the valid signal should be 0, and the out[1:0] should be a default value (e.g., 00).
// This is already handled by the valid signal logic in Step 2 and the default output in Step 3.

// Step 5: Combine the logic into a single module
// The final module should include all the logic from the previous steps and output the out[1:0] and valid signals based on the input in[3:0].
// This is already implemented above.

endmodule