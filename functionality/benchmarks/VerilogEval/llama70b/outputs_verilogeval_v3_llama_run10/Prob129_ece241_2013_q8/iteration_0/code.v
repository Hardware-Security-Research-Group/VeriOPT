// Implementation step 1: Define the states of the finite state machine
module TopModule(
    input  clk,
    input  aresetn,
    input  x,
    output reg z
);

// Define the states
parameter S0 = 2'd0; // Initial state or reset state
parameter S1 = 2'd1; // State after detecting '1' in the sequence
parameter S2 = 2'd2; // State after detecting '0' after '1' in the sequence

// Implementation step 2: Determine the state transitions
reg [1:0] current_state, next_state;

// Initialize the current state to S0
initial begin
    current_state = S0;
end

// Implementation step 3: Define the output signal z
always @(*) begin
    // Implementation step 6: Assign the output signal z
    // z should be asserted to '1' when the state machine is in state S2 and x = '1'
    if (current_state == S2 && x == 1'b1) begin
        z = 1'b1;
    end else begin
        z = 1'b0;
    end
end

// Implementation step 4: Implement the asynchronous reset
always @(posedge clk or negedge aresetn) begin
    if (~aresetn) begin
        // Reset the current state to S0
        current_state <= S0;
    end else begin
        // Update the current state based on the next state
        current_state <= next_state;
    end
end

// Implementation step 5: Write the Verilog code for the state machine
always @(*) begin
    // Define the next state based on the current state and input signal x
    case (current_state)
        S0: begin
            // S0 -> S1: When x = '1'
            if (x == 1'b1) begin
                next_state = S1;
            end else begin
                next_state = S0;
            end
        end
        S1: begin
            // S1 -> S2: When x = '0'
            if (x == 1'b0) begin
                next_state = S2;
            end else begin
                next_state = S1;
            end
        end
        S2: begin
            // S2 -> S0: When x = '1' (to recognize overlapping sequences)
            // S2 -> S0: When x = '0' (to recognize the end of the sequence)
            if (x == 1'b1) begin
                next_state = S1;
            end else begin
                next_state = S0;
            end
        end
    endcase
end

endmodule