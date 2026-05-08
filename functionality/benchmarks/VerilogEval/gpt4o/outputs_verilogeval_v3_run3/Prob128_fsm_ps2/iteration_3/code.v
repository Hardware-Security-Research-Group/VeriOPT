module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// State definitions using parameters
parameter WAIT_FOR_START = 3'b000;
parameter BYTE_1         = 3'b001;
parameter BYTE_2         = 3'b010;
parameter BYTE_3         = 3'b011;
parameter DONE_STATE     = 3'b100; // New state for signaling done

// Registers for current state and next state
reg [2:0] state; // Increased bit width for new state
reg [2:0] next_state;

// Step 2: State Register Initialization
always @(posedge clk or posedge reset) begin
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
            // Ensure transition only when full byte is received
            if (in[3] == 1'b0) begin
                next_state = BYTE_2; // Transition to BYTE_2
            end
        end
        BYTE_2: begin
            // Ensure transition only when full byte is received
            if (in[3] == 1'b0) begin
                next_state = BYTE_3; // Transition to BYTE_3
            end
        end
        BYTE_3: begin
            next_state = DONE_STATE; // Transition to DONE_STATE
        end
        DONE_STATE: begin
            done = 1;            // Signal done
            next_state = WAIT_FOR_START; // Return to WAIT_FOR_START
        end
    endcase
end

endmodule