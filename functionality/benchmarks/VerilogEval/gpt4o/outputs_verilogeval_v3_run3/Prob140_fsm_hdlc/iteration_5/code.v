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

// Registers for current state
reg [2:0] state, next_state;

// Counter to track consecutive '1's
reg [2:0] one_count;

// State Transition Logic and Counter Update
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset
        state <= IDLE;
        one_count <= 3'b000; // Reset the counter
    end else begin
        state <= next_state;
    end
end

// State Transition Conditions
always @(*) begin
    next_state = state; // Default to hold state
    case (state)
        IDLE: begin
            if (in) begin
                next_state = ONE;
            end
        end
        ONE: begin
            if (in) begin
                next_state = TWO;
            end else begin
                next_state = IDLE;
            end
        end
        TWO: begin
            if (in) begin
                next_state = THREE;
            end else begin
                next_state = IDLE;
            end
        end
        THREE: begin
            if (in) begin
                next_state = FOUR;
            end else begin
                next_state = IDLE;
            end
        end
        FOUR: begin
            if (in) begin
                next_state = FIVE;
            end else begin
                next_state = IDLE;
            end
        end
        FIVE: begin
            if (in) begin
                next_state = SIX;
            end else begin
                next_state = IDLE;
            end
        end
        SIX: begin
            if (in) begin
                next_state = SEVEN_OR_MORE;
            end else begin
                next_state = IDLE;
            end
        end
        SEVEN_OR_MORE: begin
            if (!in) begin
                next_state = IDLE;
            end
            // Stay in this state if continuous '1's are detected
        end
    endcase
end

// Counter Logic and Output Logic
always @(posedge clk) begin
    if (reset) begin
        disc <= 0;
        flag <= 0;
        err <= 0;
        one_count <= 3'b000; // Reset the counter
    end else begin
        case (state)
            IDLE: begin
                if (in) one_count <= 3'b001;
            end
            ONE, TWO, THREE, FOUR, FIVE, SIX: begin
                if (in) one_count <= one_count + 1; // Increment counter
                else one_count <= 3'b000; // Reset counter on '0'
            end
            SEVEN_OR_MORE: begin
                if (!in) one_count <= 3'b000; // Reset counter on '0'
            end
        endcase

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
                err <= 1; // Ensure err is asserted when in SEVEN_OR_MORE state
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