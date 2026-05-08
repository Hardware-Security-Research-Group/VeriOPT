// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Initialize the output vector q
reg [3:0] q;
initial q = 4'b0000;

// Step 3: Implement the D flip-flops
// Implement four D flip-flops to store the state of the counter
always @(posedge clk or posedge rst) begin
    // Step 6: Implement the synchronous reset
    if (rst) begin
        // Reset the counter to its initial state (0000)
        q <= 4'b0000;
    end else begin
        // Step 4: Implement the shift and feedback logic
        // On each clock edge, shift the state of the counter left by one bit
        // Feed back the inverted MSB to the LSB
        q <= {q[2:0], ~q[3]};
    end
end

// Step 5: Implement the state sequence
// This is implicitly implemented by the shift and feedback logic

endmodule