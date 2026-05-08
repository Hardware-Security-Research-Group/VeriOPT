module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Define state parameters
parameter IDLE = 3'b000;
parameter ONE = 3'b001;
parameter TWO = 3'b010;
parameter THREE = 3'b011;
parameter FOUR = 3'b100;
parameter FIVE = 3'b101;
parameter SIX = 3'b110;
parameter FLAG_STATE = 3'b111;
parameter ERROR_STATE = 3'b1000;

// Declare registers for FSM state and outputs
reg [3:0] current_state, next_state;

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // On reset, go to IDLE state
        current_state <= IDLE;
    end else begin
        // Update the current state to the next state
        current_state <= next_state;
    end
end

// Define the next state logic
always @(*) begin
    case (current_state)
        IDLE: begin
            if (in) next_state = ONE;
            else next_state = IDLE;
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
            if (in) next_state = ERROR_STATE; // Fix: Transition to ERROR_STATE on 7th consecutive '1'
            else next_state = FLAG_STATE; // Fix: Transition to FLAG_STATE after detecting '0111110'
        end
        FLAG_STATE: begin
            // Fix: Reset to IDLE after flag detection
            next_state = IDLE;
        end
        ERROR_STATE: begin
            // Fix: Reset to IDLE after error detection
            next_state = IDLE;
        end
        default: next_state = IDLE;
    endcase
end

// Output Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset outputs
        disc <= 0;
        flag <= 0;
        err <= 0;
    end else begin
        case (current_state)
            SIX: begin
                if (!in) begin
                    // Detected 0111110 sequence
                    disc <= 1; // Fix: Correctly assert disc for '0111110'
                    flag <= 0;
                    err <= 0;
                end else begin
                    // Detected 0111111 sequence
                    disc <= 0;
                    flag <= 0;
                    err <= 1; // Fix: Correctly assert err for 7 or more consecutive '1's
                end
            end
            FLAG_STATE: begin
                // Detected 01111110 sequence
                disc <= 0;
                flag <= 1; // Fix: Correctly assert flag for '01111110'
                err <= 0;
            end
            ERROR_STATE: begin
                // Detected 01111111+ sequence
                disc <= 0;
                flag <= 0;
                err <= 1;
            end
            default: begin
                // Default outputs
                disc <= 0;
                flag <= 0;
                err <= 0;
            end
        endcase
    end
end

endmodule