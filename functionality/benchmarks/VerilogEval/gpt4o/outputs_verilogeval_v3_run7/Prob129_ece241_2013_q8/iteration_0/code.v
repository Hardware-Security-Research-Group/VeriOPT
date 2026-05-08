module TopModule (
    input clk,       // Clock signal
    input aresetn,   // Asynchronous reset, active low
    input x,         // Input signal
    output reg z     // Output signal
);

// State encoding: We need three states for the FSM
parameter S0 = 2'b00;  // Initial state
parameter S1 = 2'b01;  // State after '1' received
parameter S2 = 2'b10;  // State after '10' received

// Registers to hold the current and next states
reg [1:0] current_state, next_state;

// Step 3: State Transition Logic
always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        current_state <= S0;  // Step 5: Asynchronous reset to initial state
    end else begin
        current_state <= next_state;  // Step 6: Update current state
    end
end

// Step 4: Output Logic and Step 3: Determine next state based on input
always @(*) begin
    // Default assignments
    next_state = current_state;
    z = 0;

    case (current_state)
        S0: begin
            if (x == 1) begin
                next_state = S1;  // Transition to S1 on '1'
            end
        end

        S1: begin
            if (x == 0) begin
                next_state = S2;  // Transition to S2 on '0'
            end else begin
                next_state = S1;  // Remain in S1 if '1'
            end
        end

        S2: begin
            if (x == 1) begin
                next_state = S1;  // Transition back to S1 on '1'
                z = 1;            // Step 4: Assert output 'z' when "101" is detected
            end else begin
                next_state = S0;  // Reset to S0 on '0'
            end
        end

        default: begin
            next_state = S0;  // Default reset state
        end
    endcase
end

endmodule