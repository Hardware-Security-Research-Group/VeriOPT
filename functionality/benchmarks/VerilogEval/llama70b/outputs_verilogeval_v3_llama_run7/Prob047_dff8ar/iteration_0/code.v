// Step 1: Define the module interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flops
reg [7:0] q_reg; // Register to hold the output of the D flip-flops

// Step 3: Connect the input d to the D flip-flops
// Step 4: Connect the clk input to the D flip-flops
// Step 5: Connect the areset input to the D flip-flops
// Step 6: Connect the outputs of the D flip-flops to the output q
// Step 7: Implement the D flip-flops using Verilog code
always @(posedge clk or negedge areset) begin
    // Check if areset is low (active high asynchronous reset)
    if (!areset) begin
        // Reset q_reg to 0
        q_reg <= 8'd0;
    end else begin
        // Update q_reg with the input d
        q_reg <= d;
    end
end

// Assign the output q to q_reg
assign q = q_reg;

endmodule