module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// State definitions using parameters
parameter WAIT_FOR_START = 2'b00;
parameter BYTE_1         = 2'b01;
parameter BYTE_2         = 2'b10;
parameter BYTE_3         = 2'b11;

// Registers for current state and next state
reg [1:0] state;
reg [1:0] next_state;

// Step 2: State Register Initialization
always @(posedge clk) begin
    if (reset) begin
        state <= WAIT_FOR_START; // Initialize state to WAIT_FOR_START on reset
        done <= 0;               // Initialize done signal to 0
    end else begin
        state <= next_state;     // Update state to the next state
    end
end

// Step 3: FSM State Transition Logic
always @(*) begin
    // Default next state and done signal
    next_state = state;
    done = 0; // Default done to 0

    case (state)
        WAIT_FOR_START: begin
            if (in[3] == 1'b1) begin
                next_state = BYTE_1; // Transition to BYTE_1 if in[3] is 1
            end
        end
        BYTE_1: begin
            next_state = BYTE_2; // Transition to BYTE_2
        end
        BYTE_2: begin
            next_state = BYTE_3; // Transition to BYTE_3
        end
        BYTE_3: begin
            done = 1;            // Fix: Signal done in BYTE_3
            next_state = WAIT_FOR_START; // Transition back to WAIT_FOR_START
        end
    endcase
end

endmodule