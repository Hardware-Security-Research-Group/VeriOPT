module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define state parameters for the state machine
parameter IDLE = 2'b00;
parameter INVERT = 2'b01;
parameter ADD_ONE = 2'b10;

// Declare state registers for current and next state
reg [1:0] current_state, next_state;

// Declare a register to hold the carry for the ADD_ONE state
reg carry;

// State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset Logic - Initialize state and output on asynchronous reset
        current_state <= IDLE;
        z <= 0;
        carry <= 0; // Initialize carry to 0
    end else begin
        // Update the current state on clock edge
        current_state <= next_state;
    end
end

// Next State and Output Logic
always @(*) begin
    // Default assignments for next state and output
    next_state = current_state;
    z = 0;

    case (current_state)
        IDLE: begin
            // Transition to INVERT state when reset is released
            if (!areset) begin
                next_state = INVERT;
            end
        end

        INVERT: begin
            // Fix: Output is the inverse of input
            z = ~x;
            // Fix: Transition to ADD_ONE if x is 0 and carry is not yet set
            if (x == 0 && carry == 0) begin
                next_state = ADD_ONE;
                carry = 1; // Set carry to 1 for addition
            end else if (x == 1) begin
                carry = 0; // Reset carry if input is 1
            end
        end

        ADD_ONE: begin
            // Fix: Output is the inverted input plus carry
            z = (~x) ^ carry;
            // Update carry for the next cycle
            carry = (~x) & carry;
            // Transition back to INVERT state to continue processing
            next_state = INVERT;
        end

        default: begin
            // Default case to handle unexpected states
            next_state = IDLE;
        end
    endcase
end

endmodule