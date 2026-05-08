module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Define state parameters for the FSM
parameter IDLE = 4'd0;
parameter ONE = 4'd1;
parameter TWO_ONES = 4'd2;
parameter THREE_ONES = 4'd3;
parameter FOUR_ONES = 4'd4;
parameter FIVE_ONES = 4'd5;
parameter SIX_ONES = 4'd6;
parameter DISCARD = 4'd7;
parameter FLAG = 4'd8;
parameter ERROR = 4'd9;

// Declare registers for current and next state
reg [3:0] state, next_state;

// Implement state transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// Implement next state logic and output logic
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
                // Fix: Handle transition to DISCARD or FLAG state
                // Transition to DISCARD if the sequence is 0111110
                next_state = DISCARD;
            end else begin
                // Transition to ERROR state for 7 or more consecutive 1's
                next_state = ERROR;
            end
        end

        DISCARD: begin
            // Assert disc for one cycle
            disc = 1;
            next_state = IDLE;  // Ensure transition back to IDLE after discarding
        end

        FLAG: begin
            // Assert flag for one cycle after detecting 01111110
            flag = 1;
            next_state = IDLE;  // Ensure transition back to IDLE
        end

        ERROR: begin
            // Assert err for one cycle after detecting 7 or more consecutive 1's
            err = 1;
            next_state = IDLE;  // Ensure transition back to IDLE
        end

        default: begin
            next_state = IDLE;
        end
    endcase
end

endmodule