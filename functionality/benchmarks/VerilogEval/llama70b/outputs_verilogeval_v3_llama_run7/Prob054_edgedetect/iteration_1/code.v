// Step 1: Declare the module
module TopModule(
    input clk, 
    input [7:0] in, 
    output reg [7:0] pedge // Declare pedge as reg, Fix: Changed from wire to reg to allow procedural assignment
);

// Step 2: Define internal signals
reg [7:0] prev_in; // internal signal to store the previous value of in

// Step 3: Detect edge transitions
// Step 4: Generate output signals
// Step 6: Implement the logic using Verilog HDL to detect the edge transitions and generate the output signals.
always @(posedge clk) begin
    // Update the previous values with the current values of in
    prev_in <= in;
    
    // Check for edge transitions
    for (int i = 0; i < 8; i++) begin
        // Check if the current bit is 1 and the previous bit is 0
        if (in[i] == 1 && prev_in[i] == 0) begin
            pedge[i] <= 1; // Set the corresponding bit in pedge to 1
        end else begin
            pedge[i] <= 0; // Otherwise, set it to 0
        end
    end
end

// Step 7: Synchronize with the clock signal `clk` to ensure that the output signals are updated on the next clock cycle.
// This is already implemented in the above always block.

// Initialize the output signals
initial begin
    pedge = 8'd0; // Initialize pedge to 0, Fix: Added to ensure pedge is initialized before use
end

endmodule