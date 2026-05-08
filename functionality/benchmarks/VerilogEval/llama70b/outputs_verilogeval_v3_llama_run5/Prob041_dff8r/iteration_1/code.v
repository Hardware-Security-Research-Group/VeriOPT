// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    // Input ports
    input clk, 
    input reset, 
    input [7:0] d, 
    // Output port
    output [7:0] q
);

// Step 2: Declare the D flip-flops
reg [7:0] q_reg; // Register to store the output of the DFFs

// Step 3: Implement the D flip-flops
// Use the following logic to implement each DFF:
// If reset is high, set the output to 0
// If clk is rising (positive edge), update the output with the input data (d)
always @(posedge clk) begin
    // Fix: Trigger the reset on the positive edge of the clock signal when the reset signal is high
    // Fix: Update q_reg with the value of d when the reset signal is low
    if (reset) begin
        // Reset q_reg to 0 when reset is high
        q_reg <= 8'b0;
    end else begin
        // Update q_reg with the value of d when reset is low
        q_reg <= d;
    end
end

// Step 4: Connect the DFFs to the output port
assign q = q_reg;

// Initial block to initialize q_reg to 0
initial begin
    // Fix: Initialize q_reg to 0 to ensure it starts in a known state
    q_reg <= 8'b0;
end

endmodule