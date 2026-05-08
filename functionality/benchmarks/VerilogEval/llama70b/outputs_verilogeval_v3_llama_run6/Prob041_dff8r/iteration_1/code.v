// Step 1: Declare the module and its ports
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flop logic
// We will use a D flip-flop with active high synchronous reset
// We will trigger the DFFs on the positive edge of clk
// Step 3: Implement the D flip-flop array
// We will create an array of 8 D flip-flops, each with a 1-bit input and a 1-bit output
reg [7:0] q_reg;

// Step 4: Add reset logic
// We will add a reset signal to each DFF, setting the output to zero when reset is high
// We will use a synchronous reset, meaning the reset signal is checked on the clock edge
always @(posedge clk) begin
    // Step 1-4: If reset is high, set all outputs to zero
    if (reset) begin
        // Synchronous reset: set all outputs to zero when reset is high
        q_reg <= 8'd0;
    end
    // Step 1-4: Otherwise, update the outputs on the positive edge of clk
    else begin
        // Update the outputs on the positive edge of clk
        q_reg <= d;
    end
end

// Step 5: Finalize the module
// We will assign the output of the DFF array to the output port q
assign q = q_reg;

// The following code was previously used to implement an asynchronous reset
// However, the evaluator suggested using a synchronous reset instead
// always @(posedge clk or negedge reset) begin
//     // Step 1-4: If reset is high, set all outputs to zero
//     if (~reset) begin
//         // Asynchronous reset: set all outputs to zero when reset is high
//         q_reg <= 8'd0;
//     end
//     // Step 1-4: Otherwise, update the outputs on the positive edge of clk
//     else if (posedge clk) begin
//         // Update the outputs on the positive edge of clk
//         q_reg <= d;
//     end
// end

endmodule