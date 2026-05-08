module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Parameters for FSM states
parameter IDLE = 3'b000;
parameter ONE = 3'b001;
parameter TWO = 3'b010;
parameter THREE = 3'b011;
parameter FOUR = 3'b100;
parameter FIVE = 3'b101;
parameter SIX = 3'b110;
parameter SEVEN_OR_MORE = 3'b111;

// Registers for current and next state
reg [2:0] state, next_state;

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// State Transition Conditions and Logic for Error Detection
always @(*) begin
    next_state = state; // Default to hold state
    case (state)
        IDLE: begin
            if (in) next_state = ONE;
        end
        ONE: begin
            if (in) next_state = TWO;
            else next_state = IDLE;
        end
        TWO: begin
            if (in) next_state = THREE;
            else next_state = IDLE;
        end
        THREE: begin
            if (in) next_state = FOUR;
            else next_state = IDLE;
        end
        FOUR: begin
            if (in) next_state = FIVE;
            else next_state = IDLE;
        end
        FIVE: begin
            if (in) next_state = SIX;
            else next_state = IDLE;
        end
        SIX: begin
            if (in) next_state = SEVEN_OR_MORE; // Fix: Only transition to error state if another '1' is detected
            else next_state = IDLE;
        end
        SEVEN_OR_MORE: begin
            if (!in) next_state = IDLE;
            // Fix: Ensure to stay in this state if continuous '1's are detected
        end
    endcase
end

// Output Logic
always @(posedge clk) begin
    if (reset) begin
        disc <= 0;
        flag <= 0;
        err <= 0;
    end else begin
        case (state)
            FIVE: begin
                if (!in) disc <= 1;
                else disc <= 0;
            end
            SIX: begin
                if (!in) flag <= 1;
                else flag <= 0;
            end
            SEVEN_OR_MORE: begin
                err <= 1; // Fix: Ensure err is asserted when in SEVEN_OR_MORE state
            end
            default: begin
                disc <= 0;
                flag <= 0;
                err <= 0;
            end
        endcase
    end
end

endmodule