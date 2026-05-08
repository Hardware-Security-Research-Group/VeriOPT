// Step 1: Define the module and ports
module ring_counter4 (
    input clk,  // Clock input
    input rst,  // Synchronous reset (active high)
    output [3:0] q  // Output vector representing internal state
);

// Step 2: Declare internal registers
reg [3:0] q;  // Initialize the output vector to 4'b0001

// Step 3: Implement the synchronous reset logic and initial value
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the synchronous reset logic
    if (rst) begin
        // Initialize the output vector to 4'b0001 on reset
        q <= 4'b0001;
    end else begin
        // Step 4: Implement the shift and wrap-around logic
        // Shift the internal registers left by one bit
        q <= {q[2:0], q[3]};
    end
end

// No additional logic is required as the D flip-flops are implicitly
// created by the always block and the output vector q is already assigned
// in the always block.

endmodule