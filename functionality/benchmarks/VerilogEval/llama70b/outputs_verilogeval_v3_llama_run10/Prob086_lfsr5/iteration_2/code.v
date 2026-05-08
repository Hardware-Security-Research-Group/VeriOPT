// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  reset,
    output [4:0] q
);

// Step 2: Determine the LFSR architecture
// The LFSR should be a 5-bit Galois LFSR with taps at bit positions 5 and 3

// Step 3: Design the LFSR logic
reg [4:0] lfsr_state; // Define the internal registers to store the LFSR state (5 bits)

// Step 4: Implement the reset logic
// FIX: Added a reset synchronization signal to ensure the reset value is assigned on the next positive edge of the clock
reg reset_sync;
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        // Set the reset synchronization signal
        reset_sync <= 1'b1;
    end else if (reset_sync) begin
        // Reset the LFSR output to 1
        lfsr_state <= 5'b10000;
        // Clear the reset synchronization signal
        reset_sync <= 1'b0;
    end
end

// Step 5: Define the LFSR logic
always @(posedge clk) begin
    if (!reset_sync) begin
        // Step 3: Define the logic to shift the LFSR state right
        // Shift the bits to the right
        reg [4:0] next_state;
        next_state[4] <= lfsr_state[3]; // Shift bit 4
        next_state[3] <= lfsr_state[2]; // Shift bit 3
        next_state[2] <= lfsr_state[1]; // Shift bit 2
        next_state[1] <= lfsr_state[0]; // Shift bit 1
        // Apply the XOR operation with the tapped bits
        next_state[0] <= lfsr_state[4] ^ lfsr_state[2] ^ lfsr_state[0]; // Tap at bit positions 5 and 3
        lfsr_state <= next_state;
    end
end

// Step 6: Define the output logic
// Assign the output q (5 bits) based on the internal LFSR state
assign q = lfsr_state;

endmodule