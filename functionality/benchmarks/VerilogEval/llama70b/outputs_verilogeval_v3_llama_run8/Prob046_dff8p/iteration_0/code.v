// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    input [7:0] d, 
    output [7:0] q
);

// Step 2: Define the internal signals and registers
reg [7:0] q_reg; // 8-bit register to store the output of the D flip-flops
reg [7:0] reset_value = 8'h34; // 8-bit register to store the reset value (0x34)

// Step 3: Implement the D flip-flops with synchronous reset
// Step 4: Assign the input values to the D flip-flops
// Step 5: Assign the output values from the D flip-flops
// Implement 8 D flip-flops with active high synchronous reset
always @(negedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Implement the synchronous reset logic
        // Reset the D flip-flops to the reset value (0x34) when the reset signal is high
        q_reg <= reset_value;
    end else begin
        // Assign the input values from the d port to the D input of each D flip-flop
        q_reg <= d;
    end
end

// Assign the output values from each D flip-flop to the corresponding bit of the q port
assign q = q_reg;

endmodule