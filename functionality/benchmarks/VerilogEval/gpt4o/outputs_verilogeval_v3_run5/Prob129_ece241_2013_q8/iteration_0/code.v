module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

// Step 2: State Declaration
// Define states using parameters
parameter IDLE = 2'b00, ONE = 2'b01, ONE_ZERO = 2'b10;

// Step 2: Declare registers for current and next state
reg [1:0] current_state, next_state;

// Step 3: State Transition Logic
always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        // Reset condition: Set current state to IDLE
        current_state <= IDLE;
    end else begin
        // Update current state to next state
        current_state <= next_state;
    end
end

// Step 3: Determine next state based on current state and input x
always @(*) begin
    case (current_state)
        IDLE: begin
            // From IDLE: Go to ONE if x is 1
            if (x == 1)
                next_state = ONE;
            else
                next_state = IDLE;
        end
        ONE: begin
            // From ONE: Go to ONE_ZERO if x is 0, else stay in ONE
            if (x == 0)
                next_state = ONE_ZERO;
            else
                next_state = ONE;
        end
        ONE_ZERO: begin
            // From ONE_ZERO: Assert z and go to ONE if x is 1, else go to IDLE
            if (x == 1) 
                next_state = ONE;
            else
                next_state = IDLE;
        end
        default: next_state = IDLE;
    endcase
end

// Step 4: Output Logic
// Mealy FSM output logic: z asserted based on current state and input x
always @(*) begin
    if (current_state == ONE_ZERO && x == 1)
        z = 1;
    else
        z = 0;
end

endmodule