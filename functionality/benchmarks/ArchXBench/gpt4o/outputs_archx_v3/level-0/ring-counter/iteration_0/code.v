// Define the module ring_counter4
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the internal registers
reg [3:0] q_reg;

// Step 2: Initialize the output vector
initial q_reg = 4'b0001;

// Step 3: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    // Implement the synchronous reset logic
    if (rst) begin
        // Reset the internal state to the initial value
        q_reg <= 4'b0001;
    end else begin
        // Step 4: Implement the shift register
        // Shift the internal state left on each clock edge
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Assign the output vector
assign q = q_reg;

endmodule