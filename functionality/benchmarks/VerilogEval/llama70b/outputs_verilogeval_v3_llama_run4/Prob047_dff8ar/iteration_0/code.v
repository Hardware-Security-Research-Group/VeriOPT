// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Declare the internal signals and registers
reg [7:0] q_reg; // 8-bit register to store the output of the DFFs

// Step 3: Implement the DFFs with active high asynchronous reset
always @(posedge clk or posedge areset) begin
    // The DFFs should be reset to 0 when the areset signal is high
    if (areset) begin
        // Reset all bits of the output register q to 0
        q_reg <= 8'd0;
    end else begin
        // The DFFs should be triggered by the positive edge of the clk signal
        // Assign the input d to the output register q
        q_reg <= d;
    end
end

// Step 4: Assign the output of the DFFs to the output register q
assign q = q_reg; // Assign the output of the DFFs to the output port q

endmodule