// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Declare the internal signals and registers
reg [7:0] q_reg; // 8-bit register to store the output q

// Step 3: Implement the 8 D flip-flops with active high asynchronous reset
// Step 4: Connect the input data to the DFFs and the output of the DFFs to the output port
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    if (areset) begin
        // Reset the output of each DFF to 0
        q_reg <= 8'd0;
    end else begin
        // Each DFF should be triggered by the positive edge of the clock signal (clk)
        q_reg <= d;
    end
end

// Connect the output of the DFFs to the output port
assign q = q_reg;

endmodule