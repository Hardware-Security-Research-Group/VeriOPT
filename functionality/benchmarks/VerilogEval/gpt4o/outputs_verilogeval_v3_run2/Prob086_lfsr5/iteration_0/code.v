module TopModule (
    input clk,
    input reset,
    output reg [4:0] q
);

// Step 2: Declare a 5-bit register to represent the state of the LFSR
reg [4:0] LFSR;

// Step 3: Implement synchronous reset logic
always @(posedge clk) begin
    if (reset) begin
        // On reset, set LFSR to 5'b00001 (reset state to 1)
        LFSR <= 5'b00001;
    end else begin
        // Step 4: LFSR update logic
        // Calculate feedback as XOR of taps at bit positions 5 and 3 with LSB
        // Shift LFSR right and insert feedback at MSB
        LFSR <= {LFSR[3:0], LFSR[4] ^ LFSR[2] ^ LFSR[0]};
    end
end

// Step 5: Assign the LFSR register to the output q
assign q = LFSR;

endmodule