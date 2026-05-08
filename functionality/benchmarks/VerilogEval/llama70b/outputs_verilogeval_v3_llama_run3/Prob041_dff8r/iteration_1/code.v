// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk,  // clock signal
    input reset,  // reset signal
    input [7:0] d,  // 8-bit input data
    output [7:0] q  // 8-bit output data
);

// Step 2: Define the D flip-flops
reg [7:0] q_reg;  // register to hold the output of the DFFs

// Step 3: Implement the synchronous reset
// Step 4: Connect the input and output ports
// Step 5: Specify the clock trigger
// Fix: Changed the sensitivity list to only include the positive edge of the clock
//      and moved the reset condition inside the always block
always @(posedge clk) begin
    // Fix: If the reset signal is high, set the output of each DFF to zero
    if (reset) begin  
        // Step 3: Set the output of each DFF to zero when the reset signal is high
        q_reg <= 8'd0;
    end else begin
        // Step 2: Define the D flip-flops and connect the input and output ports
        // Step 5: Specify that the DFFs should be triggered by the positive edge of clk
        q_reg <= d;  // assign the input data to the output register
    end
end

// Step 4: Connect the output of each DFF to the output port q
assign q = q_reg;  // assign the output register to the output port

endmodule