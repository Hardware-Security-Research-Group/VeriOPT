module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 1: Define parameters for FSM states
parameter STATE_0 = 3'b000;  // Initial state
parameter STATE_1 = 3'b001;  // Detected first '1'
parameter STATE_2 = 3'b010;  // Detected '11'
parameter STATE_3 = 3'b011;  // Detected '110'
parameter STATE_4 = 3'b100;  // Detected '1101'

// Step 2: Declare registers for current and next state
reg [2:0] state, next_state;

// Step 2: State register logic with synchronous reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure reset is synchronous and sets the initial state and output
        state <= STATE_0;
        start_shifting <= 1'b0;
    end else begin
        // Update state to next state
        state <= next_state;
    end
end

// Step 3: Next state logic based on current state and input data
always @(*) begin
    case (state)
        STATE_0: begin
            if (data) 
                next_state = STATE_1; // Transition to STATE_1 on data = 1
            else 
                next_state = STATE_0; // Remain in STATE_0
        end
        STATE_1: begin
            if (data) 
                next_state = STATE_2; // Transition to STATE_2 on data = 1
            else 
                next_state = STATE_0; // Transition back to STATE_0
        end
        STATE_2: begin
            if (~data) 
                next_state = STATE_3; // Transition to STATE_3 on data = 0
            else 
                next_state = STATE_2; // Remain in STATE_2
        end
        STATE_3: begin
            if (data) 
                next_state = STATE_4; // Transition to STATE_4 on data = 1
            else 
                next_state = STATE_0; // Transition back to STATE_0
        end
        STATE_4: begin
            next_state = STATE_4; // Remain in STATE_4 once sequence is detected
        end
        default: begin
            next_state = STATE_0; // Default to STATE_0
        end
    endcase
end

// Step 4: Output logic with fix
always @(posedge clk) begin
    if (reset) begin
        start_shifting <= 1'b0; // Fix: Ensure output is reset to 0
    end else if (state == STATE_4) begin
        start_shifting <= 1'b1; // Set output when in STATE_4
    end else begin
        start_shifting <= start_shifting; // Hold the current state of output
    end
end

endmodule