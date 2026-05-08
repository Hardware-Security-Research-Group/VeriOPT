// Step 1: Define the module interface
module TopModule(
    input clk,
    input areset,
    input [7:0] d,
    output [7:0] q
);

// Step 2: Define the internal signals and registers
reg [7:0] q_reg; // Register to store the output values of the 8 D flip-flops

// Step 3: Implement the D flip-flops
// We can use a single always block to implement all 8 D flip-flops
always @(posedge clk or posedge areset) begin
    // Step 5: Handle the reset condition
    if(areset) begin
        // Reset q_reg to 0 when areset is high
        q_reg <= 8'd0;
    end else begin
        // Assign the input d to q_reg on the positive edge of clk
        q_reg <= d;
    end
end

// Step 4: Assign the output
// Assign the value of q_reg to the output q
assign q = q_reg;

endmodule