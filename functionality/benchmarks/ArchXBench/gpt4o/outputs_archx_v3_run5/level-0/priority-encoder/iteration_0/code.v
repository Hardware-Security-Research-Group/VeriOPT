module priority_encoder_4to2 (
    input  [3:0] in,    // Step 1: Declare the 4-bit input vector
    output [1:0] out,   // Step 1: Declare the 2-bit output vector
    output       valid  // Step 1: Declare the valid signal output
);

    // Step 2: Assign Priority Logic
    // Determine the 2-bit output based on the highest-priority active input
    assign out = (in[3]) ? 2'b11 :  // If in[3] is active, set out to 11
                 (in[2]) ? 2'b10 :  // Else if in[2] is active, set out to 10
                 (in[1]) ? 2'b01 :  // Else if in[1] is active, set out to 01
                 (in[0]) ? 2'b00 :  // Else if in[0] is active, set out to 00
                           2'b00;  // Default case when no input is active

    // Step 3: Assign Valid Signal
    // Use OR operation to determine if any input is active
    assign valid = |in;  // Set valid high if any bit in 'in' is high

    // Step 4: Ensure Combinational Logic
    // The design is purely combinational, with no sequential logic elements

endmodule