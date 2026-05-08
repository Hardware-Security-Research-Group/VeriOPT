module TopModule (
    input wire clk,
    input wire reset,
    input wire data,
    output reg start_shifting
);

// Step 2: Define state encoding using parameters
parameter IDLE = 3'b000;
parameter S1 = 3'b001;
parameter S11 = 3'b010;
parameter S110 = 3'b011;
parameter S1101 = 3'b100;

// Step 3: Declare registers for current and next state
reg [2:0] state, next_state;

// Step 4: Implement synchronous reset and state transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;   // Reset sets the state to IDLE
        start_shifting <= 0;  // Reset clears start_shifting
    end else begin
        state <= next_state;  // Update state with next_state
    end
end

// Step 5: Implement combinational logic for determining next_state
always @(*) begin
    next_state = state;  // Default to remain in the current state
    case (state)
        IDLE: begin
            if (data == 1)
                next_state = S1;
        end

        S1: begin
            if (data == 1)
                next_state = S11;
            else
                next_state = IDLE;
        end

        S11: begin
            if (data == 0)
                next_state = S110;
            else
                next_state = S1;
        end

        S110: begin
            if (data == 1)
                next_state = S1101;  // Ensure transition to S1101 is correct
            else
                next_state = IDLE;
        end

        S1101: begin
            // Remain in S1101 once reached, ensuring start_shifting stays high
        end

        default: next_state = IDLE;
    endcase
end

// Step 6: Implement output logic for start_shifting
always @(posedge clk) begin
    if (reset)
        start_shifting <= 0;  // Ensure start_shifting is reset
    else if (state == S1101)
        start_shifting <= 1;  // Set start_shifting when in S1101 state
end

endmodule