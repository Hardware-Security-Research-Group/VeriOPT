module TopModule (
    input clk,
    input reset,
    output reg [4:0] q
);

// Step 2: Declare a 5-bit register to represent the state of the LFSR
reg [4:0] LFSR;

always @(posedge clk) begin
    if (reset) begin
        // On reset, set LFSR to 5'b00001 (reset state to 1)
        LFSR <= 5'b00001;
    end else begin
        // Step 4: Correct LFSR update logic
        // Calculate feedback as XOR of taps at bit positions 5 and 3
        wire feedback = LFSR[4] ^ LFSR[2];  // Fix: Corrected feedback calculation
        // Shift LFSR right and insert feedback at MSB
        LFSR <= {feedback, LFSR[4:1]};  // Fix: Corrected shifting logic to insert feedback at MSB
    end
end

// Step 5: Assign the LFSR register to the output q
assign q = LFSR;

endmodule