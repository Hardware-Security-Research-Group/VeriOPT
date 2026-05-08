module TopModule(
    input clk,
    input rst_n, // Reset signal (active low)
    input [7:0] d,
    output reg [7:0] q
);

// Define the output register q (8 bits)
reg [7:0] q_reg;

// Step 1: Implement the D flip-flop logic
// Use an always block to implement the D flip-flop logic for each of the 8 DFFs.
// Each DFF should be triggered by the positive edge of the clock signal (clk).
// The input data (d) should be assigned to the DFFs on the positive edge of the clock.
always @(posedge clk or negedge rst_n) begin
    // Fix: Added reset logic to initialize the output register q to a known state
    if (~rst_n) begin
        // Initialize the output register q to 0 on reset
        q_reg <= 8'd0; 
    end else begin
        // Update the output register q on the positive edge of the clock signal
        q_reg <= d; // Fix: Use non-blocking assignment to update the output register
    end
end

// Step 2: Assign the output values
// Assign the output values of the DFFs to the output register q.
assign q = q_reg; // Assign the output register q to the output port q

// Note: The testbench should be modified to connect the reset signal rst_n to the TopModule
// Fix: The testbench should include the following line to connect the reset signal to the TopModule
// TopModule top_module1 (.clk(clk), .rst_n(1'b1), .d(d), .q(q_dut));

endmodule