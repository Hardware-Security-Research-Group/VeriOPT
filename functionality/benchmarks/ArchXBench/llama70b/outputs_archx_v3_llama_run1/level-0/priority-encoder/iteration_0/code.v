// Step 1: Determine the Priority Encoding Logic
// The priority encoder should output the binary index of the highest-priority active input.

module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Step 2: Implement the valid signal logic
// The valid signal should be high if any of the inputs are active.
assign valid = (in[3] | in[2] | in[1] | in[0]); // Step 2: Implement OR operation across all inputs

// Step 3: Implement the output logic for each priority level
// For each priority level, check if the current input is active and none of the higher-priority inputs are active.
// If the condition is met, output the corresponding binary index.
// This can be achieved using a combination of AND and OR operations.
assign out[1:0] = (
    (in[3] ? 2'b11 : ( // Priority 3: If in[3] is 1, output 11
        (in[2] & ~in[3] ? 2'b10 : ( // Priority 2: If in[2] is 1 and in[3] is 0, output 10
            (in[1] & ~in[3] & ~in[2] ? 2'b01 : ( // Priority 1: If in[1] is 1 and in[3] and in[2] are 0, output 01
                (in[0] & ~in[3] & ~in[2] & ~in[1] ? 2'b00 : 2'b00) // Priority 0: If in[0] is 1 and all higher-priority inputs are 0, output 00
            )
        )
    )
);

// Step 4: Handle the case when no inputs are active
// If none of the inputs are active, the valid signal should be 0, and the out[1:0] should be a default value (e.g., 00).
// This is already handled by the valid signal logic in Step 2.

// Step 5: Combine the logic into a single module
// The final module should include all the logic from the previous steps and output the out[1:0] and valid signals based on the input in[3:0].
// This is already implemented above.

endmodule