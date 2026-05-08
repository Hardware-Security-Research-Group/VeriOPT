// Step 1: Define the module interface
module TopModule(
    input clk, 
    input areset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the D flip-flops
reg [7:0] q;

// Step 3: Implement the D flip-flops
always @(posedge clk or posedge areset) begin
    // Check for the asynchronous reset condition (areset is high)
    if (areset) begin
        // If reset, set the output q to 0
        q <= 8'd0;
    end else begin
        // On the positive edge of clk, assign the input d to the output q
        q <= d;
    end
end

endmodule