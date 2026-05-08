module priority_encoder_4to2 (
    input  [3:0] in,    // 4-bit input vector
    output reg [1:0] out,   // 2-bit binary output indicating highest-priority active input
    output reg valid   // Output high if any input is active
);

    // Step 2: Valid Signal Logic
    // Determine if any input is active. Use OR reduction.
    always @(*) begin
        valid = |in;  // Set valid to 1 if any bit in 'in' is 1, otherwise 0
    end

    // Step 3: Priority Encoding Logic
    // Determine the highest-priority active input and assign the corresponding binary index to 'out'.
    always @(*) begin
        // Fix: Check for undefined inputs and propagate 'x' if any input is 'x'
        if (^in === 1'bx) begin
            out = 2'bxx;  // If any input is undefined, set 'out' to 'xx'
        end else begin
            // Default output value for 'out'
            out = 2'b00;  // Default to the lowest priority (when no inputs are active)

            // Check each input bit from highest priority to lowest
            if (in[3]) begin
                out = 2'b11;  // Highest priority input
            end else if (in[2]) begin
                out = 2'b10;
            end else if (in[1]) begin
                out = 2'b01;
            end else if (in[0]) begin
                out = 2'b00;  // Lowest priority input
            end
        end
    end

endmodule