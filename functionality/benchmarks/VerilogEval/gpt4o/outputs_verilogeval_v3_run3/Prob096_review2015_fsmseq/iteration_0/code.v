module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 2: State Encoding
parameter S0 = 3'b000; // Initial state
parameter S1 = 3'b001; // After detecting first '1'
parameter S2 = 3'b010; // After detecting '11'
parameter S3 = 3'b011; // After detecting '110'
parameter S4 = 3'b100; // After detecting '1101' (sequence complete)

// Step 3: State Register
reg [2:0] state, next_state;

// Step 4: Next State Logic
always @(posedge clk or posedge reset) begin
    if (reset)
        state <= S0; // Reset to initial state
    else
        state <= next_state; // Update state to next state
end

// Step 5: State Transition Logic
always @(*) begin
    case (state)
        S0: begin
            if (data == 1)
                next_state = S1; // Transition to S1 on detecting '1'
            else
                next_state = S0; // Remain in S0
        end
        S1: begin
            if (data == 1)
                next_state = S2; // Transition to S2 on detecting another '1'
            else
                next_state = S0; // Transition back to S0
        end
        S2: begin
            if (data == 0)
                next_state = S3; // Transition to S3 on detecting '0'
            else
                next_state = S2; // Remain in S2
        end
        S3: begin
            if (data == 1)
                next_state = S4; // Transition to S4 on detecting '1'
            else
                next_state = S0; // Transition back to S0
        end
        S4: begin
            next_state = S4; // Remain in S4
        end
        default: next_state = S0; // Default to S0
    endcase
end

// Step 6: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset)
        start_shifting <= 0; // Reset output to 0
    else if (state == S4)
        start_shifting <= 1; // Set output to 1 if sequence detected
    else
        start_shifting <= 0; // Else output remains 0
end

endmodule