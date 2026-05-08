// Step 1: Module Declaration
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2-6: D Flip-Flop Implementation, Reset Logic, Clock Edge Detection, Data Assignment, and Output Assignment
reg [7:0] q_reg; // Register to hold the output

// Step 2: D Flip-Flop Implementation
// Step 4: Clock Edge Detection
always @(posedge clk) begin
    // Step 3: Reset Logic
    if (areset) begin
        // Step 5: Data Assignment
        q_reg <= d;
    end
end

// Step 3: Reset Logic
// Fix: Implement asynchronous reset
always @(*) begin
    // Step 3: Reset Logic
    // Fix: Set q_reg to 0 when areset is low (asynchronous reset)
    if (~areset) begin
        // Reset all DFFs to 0
        q_reg <= 8'd0;
    end
end

// Step 6: Output Assignment
assign q = q_reg;

endmodule