module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Step 1: Define state parameters for the FSM
parameter IDLE = 3'd0;
parameter ONE = 3'd1;
parameter TWO_ONES = 3'd2;
parameter THREE_ONES = 3'd3;
parameter FOUR_ONES = 3'd4;
parameter FIVE_ONES = 3'd5;
parameter SIX_ONES = 3'd6;
parameter FLAG = 3'd7;
parameter DISCARD = 3'd8;
parameter ERROR = 3'd9;

// Step 2: Declare registers for current and next state
reg [3:0] state, next_state;

// Step 3: Implement state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Step 5: Initialize FSM to IDLE state on reset
        state <= IDLE;
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Step 4: Implement next state logic and output logic
always @(*) begin
    // Default outputs
    disc = 0;
    flag = 0;
    err = 0;

    case (state)
        IDLE: begin
            if (in == 1'b1)
                next_state = ONE;
            else
                next_state = IDLE;
        end

        ONE: begin
            if (in == 1'b1)
                next_state = TWO_ONES;
            else
                next_state = IDLE;
        end

        TWO_ONES: begin
            if (in == 1'b1)
                next_state = THREE_ONES;
            else
                next_state = IDLE;
        end

        THREE_ONES: begin
            if (in == 1'b1)
                next_state = FOUR_ONES;
            else
                next_state = IDLE;
        end

        FOUR_ONES: begin
            if (in == 1'b1)
                next_state = FIVE_ONES;
            else
                next_state = IDLE;
        end

        FIVE_ONES: begin
            if (in == 1'b1)
                next_state = SIX_ONES;
            else
                next_state = IDLE;
        end

        SIX_ONES: begin
            if (in == 1'b0) begin
                next_state = DISCARD;
                disc = 1;
            end else
                next_state = ERROR;
        end

        DISCARD: begin
            next_state = IDLE;
            disc = 1;
        end

        FLAG: begin
            next_state = IDLE;
            flag = 1;
        end

        ERROR: begin
            next_state = IDLE;
            err = 1;
        end

        default: begin
            next_state = IDLE;
        end
    endcase
end

endmodule