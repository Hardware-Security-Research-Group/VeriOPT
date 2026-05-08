module priority_encoder_4to2 (
    input  [3:0] in,    // Step 1a: Define the 4-bit input vector
    output [1:0] out,   // Step 1a: Define the 2-bit output vector
    output       valid  // Step 1a: Define the 1-bit valid signal
);

    // Step 2: Implement the Priority Encoding Logic
    // Step 2b: Determine the index of the highest-priority active input
    assign out = (in[3] ? 2'b11 :  // If in[3] is high, highest priority
                  in[2] ? 2'b10 :  // Else if in[2] is high, next priority
                  in[1] ? 2'b01 :  // Else if in[1] is high, next priority
                  in[0] ? 2'b00 :  // Else if in[0] is high, lowest priority
                  2'b00);          // Default case, should not occur due to valid

    // Step 3: Determine the Valid Output
    // Step 3a: Set valid to 1 if any input is active
    assign valid = (in[3] | in[2] | in[1] | in[0]);

endmodule