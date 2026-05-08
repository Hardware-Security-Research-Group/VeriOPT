module TopModule (
    input wire clk,     // Input clock signal
    input wire reset,   // Active-high synchronous reset signal
    output reg [4:0] q  // 5-bit output representing the state of the LFSR
);

    // Step 3: Compute the feedback bit using XOR of tap positions and LSB
    // Fix: Ensure feedback XORs the correct tap positions q[0] and q[2]
    wire feedback;
    assign feedback = q[0] ^ q[2]; // Correct feedback logic for tap positions

    // Step 4: LFSR logic using always block triggered on positive edge of clk
    always @(posedge clk) begin
        if (reset) begin
            // Sub-step 4a: If reset is high, set LFSR to initial non-zero state
            // Fix: Ensure reset correctly initializes q to a non-zero state
            q <= 5'b00001; // Initialize to 1 to avoid all-zero state
        end else begin
            // Sub-step 4b: Shift LFSR and update with feedback
            // Fix: Correctly shift right and insert feedback at MSB
            q <= {feedback, q[4:1]}; // Shift and update LFSR
        end
    end

endmodule