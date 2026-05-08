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
// We will use an asynchronous reset, meaning the reset signal is checked separately from the clock edge
always @(posedge clk or negedge reset) begin
    // Step 1-4: If reset is high, set all outputs to zero
    if (~reset) begin
        // Asynchronous reset: set all outputs to zero when reset is high
        q_reg <= 8'd0;
    end
    // Step 1-4: Otherwise, update the outputs on the positive edge of clk
    else if (posedge clk) begin
        // Update the outputs on the positive edge of clk
        q_reg <= d;
    end
end

// Step 5: Finalize the module
// We will assign the output of the DFF array to the output port q
assign q = q_reg;

// Alternatively, we can use 8 separate D flip-flops, each with its own reset
// reg [0:7] q_reg_separate;
// always @(posedge clk or negedge reset) begin
//     if (~reset) begin
//         // Asynchronous reset: set all outputs to zero when reset is high
//         for (int i = 0; i < 8; i++) begin
//             q_reg_separate[i] <= 1'd0;
//         end
//     end
//     else if (posedge clk) begin
//         // Update the outputs on the positive edge of clk
//         for (int i = 0; i < 8; i++) begin
//             q_reg_separate[i] <= d[i];
//         end
//     end
// end
// assign q = q_reg_separate;

endmodule