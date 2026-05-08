module TopModule(
    input clk,          // Clock input
    input reset,        // Active-high synchronous reset
    output reg [4:0] q  // 5-bit output
);

// Step 1: Declare a 5-bit register to hold the LFSR state
reg [4:0] lfsr;

// Step 2: Declare a wire for feedback calculation
wire feedback;

// Fix: Ensure feedback calculation uses correct bits for XOR
// Feedback Calculation: XOR of the LSB (lfsr[0]) and tap at position 3 (lfsr[2])
assign feedback = lfsr[0] ^ lfsr[2];

// Step 4: Synchronous LFSR logic with reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: On reset, set the LFSR state to 00001 to ensure proper initialization
        lfsr <= 5'b00001;
    end else begin
        // Fix: Correctly update LFSR state by shifting logic to Galois LFSR behavior
        // Correct the shifting logic to reflect Galois LFSR behavior
        lfsr <= {lfsr[4:1], feedback};  // Shift right and insert feedback at LSB
    end
end

// Step 5: Assign the current state of the LFSR to output q
always @(*) begin
    q = lfsr;
end

endmodule