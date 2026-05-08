module TopModule (
    input clk,          // Clock signal
    input reset,        // Synchronous reset signal (active high)
    output reg [31:0] q // 32-bit output representing the state of the LFSR
);

// Internal register to hold the current state of the LFSR
reg [31:0] q_reg;

// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Step 3: Implement the Reset Logic
    if (reset) begin
        // If reset is high, set the LFSR state to 32'h1
        q_reg <= 32'h1;
    end else begin
        // Step 4: Implement the LFSR Logic
        // Fix: Verify and confirm feedback logic is correctly implemented
        reg feedback; 
        feedback = q_reg[31] ^ q_reg[21] ^ q_reg[1] ^ q_reg[0]; // Ensure correct XOR taps
        
        // Shift the register to the right and insert feedback bit in MSB
        q_reg <= {feedback, q_reg[31:1]};
    end
end

// Step 5: Assign the Output
// Assign the current state of the LFSR to the output q
assign q = q_reg;

endmodule