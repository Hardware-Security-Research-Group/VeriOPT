// Step 1: Define the module and parameters
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Initialize the internal state variable
// Initialize the internal state variable to 4'b0000
reg [3:0] state; 
reg first_edge; // Flag to indicate whether the first clock edge has occurred
initial state = 4'b0000; 
initial first_edge = 1'b1; // Initialize the flag to 1

// Step 3: Implement the D flip-flops and shift and feedback logic
// Implement the synchronous reset
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the counter to its initial state (0000)
        state <= 4'b0000;
        first_edge <= 1'b1; // Reset the flag to 1 on reset
    end else if (first_edge) begin
        // On the first clock edge, do not update the state
        first_edge <= 1'b0; // Set the flag to 0 on the first clock edge
    end else if (state == 4'b1000) begin
        // On each clock edge, reset the state to 0000 when it reaches 1000
        state <= 4'b0000;
    end else begin
        // Use a case statement to define the next state for each current state
        case(state)
            4'b0000: state <= 4'b0001; // Next state for 0000
            4'b0001: state <= 4'b0011; // Next state for 0001
            4'b0011: state <= 4'b0111; // Next state for 0011
            4'b0111: state <= 4'b1111; // Next state for 0111
            4'b1111: state <= 4'b1110; // Next state for 1111
            4'b1110: state <= 4'b1100; // Next state for 1110
            4'b1100: state <= 4'b1000; // Next state for 1100
            4'b1000: state <= 4'b0000; // Next state for 1000
        endcase
    end
end

// Step 4: Assign the internal state to the output port
assign q = state; // Assign the internal state to the output port

endmodule