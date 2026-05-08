// Step 1: Define the module interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q // Changed the output port name back to q to match the testbench
);

// Step 2: Define the D flip-flops
// Define a register to store the output
reg [7:0] q_reg; // Define a register to store the output

// Step 3: Implement the D flip-flops
// Use an always block to describe the behavior of the D flip-flops
always @(posedge clk or posedge areset) begin
    // Check for the asynchronous reset condition (areset is high)
    // Fix: Using posedge areset to ensure asynchronous reset on the positive edge of areset
    if (areset) begin
        // If reset, set the output to 0
        q_reg <= 8'd0;
    end else begin
        // On the positive edge of clk, assign the input d to the output
        q_reg <= d;
    end
end

// Step 4: Assign the output of the register to the output port
// Fix: Assign q_reg to q to ensure correct output
assign q = q_reg; // Assign q_reg to q to ensure correct output

endmodule