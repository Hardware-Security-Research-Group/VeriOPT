// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flops and their behavior
reg [7:0] q_reg; // 8-bit register to hold the output of the flip-flops

// Step 3: Assign the input data to the D flip-flops
// Step 4: Assign the output of the flip-flops to the output port q
// Step 5: Implement the synchronous reset logic
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the synchronous reset logic
    if (reset) begin // If reset is high, reset the flip-flops to zero
        q_reg <= 8'd0; // Reset the output to zero
    end else begin
        // Step 2: Define the D flip-flops and their behavior
        // Step 3: Assign the input data to the D flip-flops
        q_reg <= d; // Assign the input data to the output of the flip-flops
    end
end

// Step 6: Combine the flip-flops and logic to form the TopModule
assign q = q_reg; // Assign the output of the flip-flops to the output port q

endmodule