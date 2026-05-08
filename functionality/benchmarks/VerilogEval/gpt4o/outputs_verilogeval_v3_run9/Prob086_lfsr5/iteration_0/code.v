module TopModule(
    input clk,          // Clock input
    input reset,        // Active-high synchronous reset
    output reg [4:0] q  // 5-bit output
);

// Step 1: Declare a 5-bit register to hold the LFSR state
reg [4:0] lfsr;

// Step 2: Declare a wire for feedback calculation
wire feedback;

// Step 3: Calculate the feedback based on tap positions 5 and 3 (bit indices 4 and 2)
assign feedback = q[0] ^ q[2];  // XOR of the LSB and the tap at position 3

// Step 4: Synchronous LFSR logic with reset
always @(posedge clk) begin
    if (reset) begin
        // Step 2a: On reset, set the LFSR state to 00001
        lfsr <= 5'b00001;
    end else begin
        // Step 4: Update the LFSR state on each clock cycle
        lfsr <= {feedback, lfsr[4:1]};  // Shift right and insert feedback at MSB
    end
end

// Step 5: Assign the current state of the LFSR to output q
assign q = lfsr;

endmodule