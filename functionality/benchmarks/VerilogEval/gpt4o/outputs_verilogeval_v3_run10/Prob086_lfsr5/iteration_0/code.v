module TopModule (
    input clk,       // Clock input
    input reset,     // Synchronous reset input (active high)
    output reg [4:0] q // 5-bit output representing the LFSR state
);

    // Step 3: Synchronous Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // 3a. If reset is high, initialize LFSR to a non-zero state
            q <= 5'b00001;
        end else begin
            // Step 4: LFSR Shift and Feedback Logic
            // 4a. Compute the feedback bit as XOR of bit positions 5 and 3
            // (zero-indexed as 4 and 2)
            wire feedback = q[4] ^ q[2];
            
            // 4b. Shift the register q to the right
            q <= {feedback, q[4:1]};
            // 4c. Assign the computed feedback bit to MSB
        end
    end

    // Step 5: Output Logic
    // 5a. The register q directly represents the output of the LFSR

endmodule