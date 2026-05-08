module TopModule(
    input clk,          // Step 1: Input clock signal
    input areset,       // Step 1: Input asynchronous reset signal (active high)
    input [7:0] d,      // Step 1: 8-bit input data
    output reg [7:0] q  // Step 1: 8-bit output representing the state of the D flip-flops
);

// Step 3: Always block to implement D flip-flops with asynchronous reset
always @(posedge clk or posedge areset) begin
    // Reset condition
    if (areset) begin
        q <= 8'b0; // Step 2: Reset output to 0 when areset is high
    end else begin
        q <= d; // Step 2: On positive clock edge, assign input d to output q
    end
end

endmodule