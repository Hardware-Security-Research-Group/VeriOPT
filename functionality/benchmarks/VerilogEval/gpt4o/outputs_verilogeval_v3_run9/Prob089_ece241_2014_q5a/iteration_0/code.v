module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Define state parameters
parameter IDLE = 2'b00;
parameter INVERT = 2'b01;
parameter ADD_ONE = 2'b10;

// Declare state registers
reg [1:0] current_state, next_state;

// Flip-flop to hold the carry for the ADD_ONE state
reg carry;

// State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset Logic: Initialize state and output
        current_state <= IDLE;
        z <= 0;
        carry <= 0;
    end else begin
        // Update the current state
        current_state <= next_state;
    end
end

// Next State and Output Logic
always @(*) begin
    // Default assignments
    next_state = current_state;
    z = 0;

    case (current_state)
        IDLE: begin
            // Move to INVERT state on reset release
            if (!areset) begin
                next_state = INVERT;
            end
        end

        INVERT: begin
            // Output is the inverse of input
            z = ~x;
            // Move to ADD_ONE state if input bit is 0
            if (x == 0) begin
                next_state = ADD_ONE;
                carry = 1;
            end
        end

        ADD_ONE: begin
            // Output is the inverted input plus carry
            z = ~x ^ carry;
            // Update carry
            carry = ~x & carry;
            // Move back to INVERT state to continue processing
            next_state = INVERT;
        end

        default: begin
            next_state = IDLE;
        end
    endcase
end

endmodule