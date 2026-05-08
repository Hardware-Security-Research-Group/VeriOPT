module TopModule(
    input clk,          // Clock signal
    input a,            // Input signal 'a'
    output reg [2:0] q  // 3-bit output signal 'q'
);

// Register declaration
// q_reg is used to store the current state of the output 'q'
reg [2:0] q_reg;

// Initial block to set the initial value of q_reg
// Fix: Ensure q_reg is initialized correctly at start
initial begin
    q_reg = 3'b000; // Initialize based on waveform requirements
end

// Always block for sequential logic
// This block is triggered on the positive edge of the clock signal
always @(posedge clk) begin
    // Fix: Correct logic for q update based on input 'a'
    if (a == 1'b1) begin
        // If 'a' is 1, hold q_reg at 4
        q_reg <= 3'b100;
    end else if (a == 1'b0) begin
        // If 'a' is 0, increment q_reg from the last held value
        if (q_reg == 3'b100) begin
            q_reg <= 3'b000; // Reset to 0 after reaching 4
        end else begin
            q_reg <= q_reg + 1'b1; // Continue incrementing
        end
    end
end

// Step 5: Output Assignment
// Assign the value of q_reg to the output 'q'
assign q = q_reg;

endmodule