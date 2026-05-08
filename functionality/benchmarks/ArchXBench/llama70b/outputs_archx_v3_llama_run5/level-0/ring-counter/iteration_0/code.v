// Step 1: Define the module and its ports
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Declare the internal registers
reg [3:0] q_reg; // Internal state of the ring counter

// Step 3: Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    // Step 3a: Reset the internal state to 4'b0001 when rst is high
    if (rst) begin
        q_reg <= 4'b0001;
    end
    // Step 4: Implement the ring counter logic
    else begin
        // Step 4a: Shift the internal state left by one bit
        q_reg <= {q_reg[2:0], q_reg[3]};
    end
end

// Step 5: Implement the state sequence
// No additional code needed, as the state sequence is implemented in the always block

// Step 6: Assign the output
assign q = q_reg; // Assign the internal state to the output port

endmodule