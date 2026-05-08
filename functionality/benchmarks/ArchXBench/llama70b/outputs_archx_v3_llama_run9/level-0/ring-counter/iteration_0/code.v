module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Initialize the counter
// Define the width of the counter (4 bits) and the initial state of the counter (4'b0001)
reg [3:0] q_reg; // register to hold the current state of the counter
initial q_reg = 4'b0001; // initialize the counter to 4'b0001

// Step 2: Shift the counter
// On each rising clock edge, shift the register left and wrap around the MSB to LSB
always @(posedge clk or posedge rst) begin
    // Step 3: Implement the shift logic
    // Use a combination of bitwise operations (e.g., shift, AND, OR) to implement the left shift and wrap around
    if (rst) begin // Step 5: Handle the reset
        // On reset, initialize the counter to the initial state (4'b0001)
        q_reg <= 4'b0001;
    end else begin
        // Use a combination of bitwise operations to implement the left shift and wrap around
        q_reg <= {q_reg[2:0], q_reg[3]}; // shift left and wrap around MSB to LSB
    end
end

// Step 4: Assign the output
// Assign the current state of the counter to the output vector q
assign q = q_reg;

endmodule