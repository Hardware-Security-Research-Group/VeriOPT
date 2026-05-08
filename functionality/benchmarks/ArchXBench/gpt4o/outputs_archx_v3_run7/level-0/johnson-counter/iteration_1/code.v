module johnson_counter4 (
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    output [3:0] q     // Output vector representing internal state
);

// Step 2: Declare Registers
reg [3:0] q_reg;      // Register to hold the state of the Johnson counter

// Step 3: Synchronous Logic
always @(posedge clk) begin
    // Fix: Ensure reset initializes q_reg to 4'b0000
    if (rst) begin
        q_reg <= 4'b0000; // Correctly initialize q_reg to 4'b0000
    end else begin
        // Substep 3b: Shift left and feed back inverted MSB into LSB
        q_reg <= {q_reg[2:0], ~q_reg[3]};
    end
end

// Step 4: Output Logic
assign q = q_reg;     // Assign the value of q_reg to the output q

endmodule