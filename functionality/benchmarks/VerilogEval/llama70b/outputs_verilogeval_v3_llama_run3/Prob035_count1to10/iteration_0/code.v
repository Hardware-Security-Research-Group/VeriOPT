module TopModule(
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 1: Declare the module
// The module TopModule is declared with input and output ports as specified in the problem statement.

// Step 2: Declare internal registers and wires
reg [3:0] q_reg; // Declare a 4-bit register to store the current count value
reg [3:0] q_next; // Declare a 4-bit wire to store the next count value

// Step 3: Implement the reset logic
// Implement the reset logic to reset the counter to 1 when the reset input is high
always @(posedge clk or posedge reset) begin
    if (reset) begin // Check if the reset input is high
        // Step 3a: Reset the q_reg to 1
        q_reg <= 4'd1; // Reset the counter to 1
    end else begin
        // Step 4: Implement the counting logic
        // Implement the counting logic to increment the q_reg by 1 on each positive edge of the clk signal
        if (q_reg == 4'd10) begin // Check if the current count value is 10
            // Step 4a: Reset the q_reg to 1
            q_reg <= 4'd1; // Reset the counter to 1
        end else begin
            // Step 4b: Increment the q_reg by 1
            q_reg <= q_reg + 4'd1; // Increment the counter by 1
        end
    end
end

// Step 5: Assign the output
// Assign the output q to the current count value stored in q_reg
assign q = q_reg;

// Step 6: Implement the sequential logic
// The sequential logic is already implemented in the always block above

endmodule