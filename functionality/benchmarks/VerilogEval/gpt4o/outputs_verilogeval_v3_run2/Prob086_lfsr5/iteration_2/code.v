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
        // Declare feedback as reg and calculate feedback as XOR of taps at bit positions 5 and 3
        reg feedback;
        feedback = LFSR[4] ^ LFSR[2];  // Fix: Declare feedback as reg and calculate it
        // Shift LFSR right and insert feedback at MSB
        LFSR <= {feedback, LFSR[4:1]};  // Fix: Corrected shifting logic to insert feedback at MSB
    end
end

// Step 5: Assign the LFSR register to the output q
assign q = LFSR;

endmodule