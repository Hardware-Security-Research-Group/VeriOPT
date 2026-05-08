// Step 1: Define the module and ports
// Fix: Changed output reg [3:0] q to output [3:0] q to avoid conflict with testbench
module ring_counter4 (
    input clk,  // Clock input
    input rst,  // Synchronous reset (active high)
    output [3:0] q  // Output vector representing internal state
);

// Step 2: Declare internal registers
reg [3:0] q_reg;  // Internal register to store the state

// Step 3: Implement the synchronous reset logic and initial value
// Fix: Added initial block to initialize q_reg to 4'b0001
initial begin
    // Initialize the internal register to 4'b0001
    q_reg <= 4'b0001;
end

always @(posedge clk or posedge rst) begin
    // Step 3: Implement the synchronous reset logic
    if (rst) begin
        // Initialize the internal register to 4'b0001 on reset
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Implement the shift and wrap-around logic
        // Shift the internal registers left by one bit
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Assign the output vector
// Fix: Assigned q_reg to q to provide the correct output
assign q = q_reg;

endmodule