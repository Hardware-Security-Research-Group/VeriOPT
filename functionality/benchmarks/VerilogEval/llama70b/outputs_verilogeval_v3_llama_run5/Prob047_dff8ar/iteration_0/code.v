// Step 1: Define the module and ports
module TopModule(
    input  clk,        // input clock signal
    input  areset,     // input active high asynchronous reset signal
    input  [7:0] d,    // input 8-bit data signal
    output [7:0] q     // output 8-bit signal
);

// Step 2: Declare the D flip-flops
reg [7:0] q_reg;  // register to hold the output of the DFFs

// Step 3: Implement the D flip-flop logic
always @(posedge clk or posedge areset) begin
    // Implement the logic to reset the output to 0 when areset is high
    if (areset) begin
        // Reset the output to 0
        q_reg <= 8'd0;
    end else begin
        // Load the input data d into the DFF on the positive edge of clk
        q_reg <= d;
    end
end

// Step 4: Connect the DFFs to the input and output ports
assign q = q_reg;  // Connect the output of the DFF to the output port

endmodule