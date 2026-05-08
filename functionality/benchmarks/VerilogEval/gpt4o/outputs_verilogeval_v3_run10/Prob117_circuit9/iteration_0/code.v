module TopModule(
    input clk,          // Clock signal
    input a,            // Input signal 'a'
    output reg [2:0] q  // 3-bit output signal 'q'
);

// Register declaration
// q_reg is used to store the current state of the output 'q'
reg [2:0] q_reg;

// Always block for sequential logic
// This block is triggered on the positive edge of the clock signal
always @(posedge clk) begin
    // Step 4: Conditional Logic for q Update
    // Check the value of input 'a'
    if (a == 1'b1) begin
        // If 'a' is 1, set q_reg to 4
        q_reg <= 3'b100;
    end else begin
        // If 'a' is 0, increment q_reg
        if (q_reg == 3'b111) begin
            // Wrap around to 0 after reaching 7
            q_reg <= 3'b000;
        end else begin
            q_reg <= q_reg + 1'b1;
        end
    end
end

// Step 5: Output Assignment
// Assign the value of q_reg to the output 'q'
assign q = q_reg;

endmodule