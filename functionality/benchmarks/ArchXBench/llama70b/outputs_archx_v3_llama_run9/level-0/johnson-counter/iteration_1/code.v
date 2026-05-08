// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Initialize the internal state variable
// We need to rename the reg variable to avoid naming conflict with the output port q
reg [3:0] state; // Renamed the reg variable from q to state
initial state = 4'b0000; // Initialize the internal state variable

// Step 3: Implement the D flip-flops and shift and feedback logic
// Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the counter to its initial state (0000)
        state <= 4'b0000;
    end else begin
        // On each clock edge, shift the state of the counter left by one bit
        // Feed back the inverted MSB to the LSB
        state <= {state[2:0], ~state[3]};
    end
end

// Step 4: Assign the internal state to the output port
// We need to assign the value of the internal state variable to the output port q
assign q = state; // Assign the internal state to the output port q

endmodule