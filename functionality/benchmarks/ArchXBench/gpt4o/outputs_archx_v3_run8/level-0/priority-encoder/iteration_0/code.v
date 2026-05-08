module priority_encoder_4to2 (
    input  [3:0] in,     // 4-bit input vector
    output [1:0] out,    // 2-bit binary output indicating highest-priority active input
    output       valid   // Output high if any input is active
);

    // Step 4a: Assign the 'out' output using priority logic
    // Check each input from highest (in[3]) to lowest (in[0]) priority
    assign out = (in[3]) ? 2'b11 :  // If in[3] is active, set out to 2'b11
                 (in[2]) ? 2'b10 :  // Else if in[2] is active, set out to 2'b10
                 (in[1]) ? 2'b01 :  // Else if in[1] is active, set out to 2'b01
                 (in[0]) ? 2'b00 :  // Else if in[0] is active, set out to 2'b00
                 2'b00;             // Default case if no inputs are active (redundant but safe)

    // Step 4b: Assign the 'valid' output
    // Use OR reduction to determine if any input is active
    assign valid = |in;  // valid is high if any bit of 'in' is high

endmodule