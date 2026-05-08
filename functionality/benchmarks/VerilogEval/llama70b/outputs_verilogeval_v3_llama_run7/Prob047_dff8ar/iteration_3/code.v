// Step 1: Define the module interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flops
reg [7:0] q_reg; // Register to hold the output of the D flip-flops

// Step 3: Implement asynchronous reset
// Always block for asynchronous reset
always @(negedge areset) begin
    // Fix: Implement asynchronous reset by resetting q_reg to 0 when areset is low
    q_reg <= 8'd0;
end

// Always block for clock
always @(posedge clk) begin
    // Fix: Update q_reg with d when areset is high
    if (areset) begin
        q_reg <= d;
    end else begin
        // Fix: Keep the value of q_reg when areset is low and clk is high
        q_reg <= q_reg;
    end
end

// Assign the output q to q_reg
assign q = q_reg;

endmodule