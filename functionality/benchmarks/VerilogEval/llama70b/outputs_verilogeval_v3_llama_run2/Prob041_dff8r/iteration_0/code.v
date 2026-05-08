// Step 1: Module Declaration
module TopModule(
    input clk,  // Input clock signal
    input reset,  // Input reset signal
    input [7:0] d,  // Input data (8 bits)
    output [7:0] q  // Output data (8 bits)
);

// Step 2: D Flip-Flop Instantiation
reg [7:0] q_reg;  // Register to hold the output of each D flip-flop

// Step 2.1: Instantiate 8 D flip-flops
always @(posedge clk or posedge reset) begin  // Step 4: Clock Trigger
    if (reset) begin  // Step 3: Reset Logic
        // Step 3.1: Implement the reset logic to set the output of each D flip-flop to zero
        q_reg <= 8'd0;
    end else begin
        // Step 2.2: Connect the input d to the corresponding input of each D flip-flop
        // Step 2.3: Connect the output of each D flip-flop to the corresponding bit of the output port q
        q_reg <= d;  // Assign the input d to the output q
    end
end

// Step 5: Output Assignment
assign q = q_reg;  // Assign the output of each D flip-flop to the corresponding bit of the output port q

endmodule