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
always @(posedge clk or posedge reset) begin
    // Step 4: Connect the DFFs to the input and output ports
    // Connect the input port d to the data input of each DFF
    // Connect the clock input clk to the clock input of each DFF
    // Connect the reset input reset to the reset input of each DFF
    if (reset) begin
        // Step 5: Specify the reset condition
        // When the reset signal is high, set the output of each DFF to 0
        q_reg <= 8'b0;
    end else begin
        // Update the output of each DFF with the input data (d)
        q_reg <= d;
    end
end

// Step 4: Connect the DFFs to the output port
assign q = q_reg;

endmodule