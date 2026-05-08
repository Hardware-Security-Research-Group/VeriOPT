module TopModule (
    input clk,
    input reset,
    output reg [4:0] q
);

// Step 2: Declare a 5-bit register to represent the state of the LFSR
reg [4:0] LFSR;

// Declare feedback as a reg outside the always block
reg feedback;

always @(posedge clk) begin
    if (reset) begin
        // Fix: On reset, set LFSR to 5'b00001 (ensure reset state to 1)
        LFSR <= 5'b00001;
    end else begin
        // Step 4: Correct LFSR update logic
        // Calculate feedback as XOR of taps at bit positions 5 and 3
        feedback = LFSR[4] ^ LFSR[2];  // Calculate feedback using correct tap positions
        // Fix: Shift LFSR right and insert feedback at MSB
        LFSR <= {feedback, LFSR[4:1]};
    end
end

// Step 5: Assign the LFSR register to the output q
assign q = LFSR;

endmodule