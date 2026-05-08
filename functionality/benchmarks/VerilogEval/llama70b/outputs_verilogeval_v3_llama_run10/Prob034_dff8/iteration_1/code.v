// Step 1: Declare the module and its ports
module TopModule(
    input clk,  // clock input
    input [7:0] d,  // 8-bit input data
    output [7:0] q  // 8-bit output data
);

// Step 2: Define the D flip-flops
reg [7:0] q_reg;  // register to store the output of the DFFs

// Step 3: Initialize the q_reg register to 0
// This is a fix to ensure the q_reg register has a known value at the start of the simulation
initial begin
    q_reg = 8'd0;  // initialize q_reg to 0
end

// Step 4: Trigger the DFFs with the positive edge of the clock
always @(posedge clk) begin  // trigger the DFFs on the positive edge of the clock
    q_reg <= d;  // assign the input data to the output register
end

// Step 5: Connect the Q outputs of the DFFs to the output port
assign q = q_reg;  // assign the output of the register to the output port

// Alternatively, we can also use the following implementation
// always @(posedge clk or negedge clk) begin  // trigger the DFFs on the positive edge of the clock
//     if (~clk) begin
//         q_reg = 8'd0;  // initialize q_reg to 0 on reset
//     end else begin
//         q_reg <= d;  // assign the input data to the output register
//     end
// end

endmodule