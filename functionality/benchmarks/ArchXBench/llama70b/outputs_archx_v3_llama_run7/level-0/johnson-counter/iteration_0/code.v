// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Initialize the counter
reg [3:0] q_reg; // Initialize the counter output
initial q_reg = 4'b0000; // Initialize the counter to 0000

// Step 3: Define the D flip-flops
reg [3:0] d_ff; // Define the D flip-flops

// Step 4: Implement the shift and feedback logic
always @(posedge clk or posedge rst) begin
    // Step 5: Implement the state sequence
    if (rst) begin // Step 7: Implement the synchronous reset
        // Reset the counter to its initial state
        q_reg <= 4'b0000;
    end else begin
        // Shift the current state left by one bit and feed back the inverted MSB to the LSB
        q_reg <= {q_reg[2:0], ~q_reg[3]};
    end
end

// Step 6: Define the output logic
assign q = q_reg; // Assign the current state of the counter to the output

endmodule