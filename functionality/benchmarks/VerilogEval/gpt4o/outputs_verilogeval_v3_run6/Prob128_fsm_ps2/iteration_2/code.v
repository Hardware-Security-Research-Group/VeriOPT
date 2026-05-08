module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// State encoding for the FSM
parameter IDLE = 2'b00;
parameter BYTE1_RECEIVED = 2'b01;
parameter BYTE2_RECEIVED = 2'b10;
parameter BYTE3_RECEIVED = 2'b11; // Extra state to handle done signal timing

// Registers to hold the current state and next state
reg [1:0] current_state, next_state;

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // On reset, set the state to IDLE
        current_state <= IDLE;
    end else begin
        // Update the current state to the next state every clock cycle
        current_state <= next_state;
    end
end

// Next State Logic
always @(*) begin
    case (current_state)
        IDLE: begin
            // In IDLE state, look for the start of a message (in[3] == 1)
            if (in[3]) begin
                next_state = BYTE1_RECEIVED;
            end else begin
                next_state = IDLE;
            end
        end

        BYTE1_RECEIVED: begin
            // Transition to BYTE2_RECEIVED after receiving the second byte
            next_state = BYTE2_RECEIVED;
        end

        BYTE2_RECEIVED: begin
            // Transition to BYTE3_RECEIVED after receiving the third byte
            next_state = BYTE3_RECEIVED;
        end

        BYTE3_RECEIVED: begin
            // FIX: After signaling done, check if a new message starts immediately
            if (in[3]) begin
                next_state = BYTE1_RECEIVED;
            end else begin
                next_state = IDLE;
            end
        end

        default: begin
            // Default case to handle unexpected states
            next_state = IDLE;
        end
    endcase
end

// Output Logic for done signal
always @(posedge clk) begin
    if (reset) begin
        // Reset the done signal on reset
        done <= 1'b0;
    end else begin
        // FIX: Set done high after the third byte is detected for one cycle
        if (current_state == BYTE2_RECEIVED) begin
            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end
end

endmodule