`timescale 1ns/1ns

module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2: Define the FSM states
parameter IDLE = 2'b00, BYTE1 = 2'b01, BYTE2 = 2'b10, BYTE3 = 2'b11;

// Step 3: Registers for current and next state
reg [1:0] current_state, next_state;

// Step 3: Implement the state transition logic for the FSM
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE; // Reset the state to IDLE
        done <= 1'b0; // Fix: Ensure done is reset during reset
    end else begin
        current_state <= next_state; // Update state
        if (current_state == BYTE3) begin
            done <= 1'b1; // Fix: Assert done after third byte
        end else begin
            done <= 1'b0; // Fix: De-assert done in other states
        end
    end
end

// Step 4: Determine the next state logic
always @(*) begin
    // Default next state is the current state
    next_state = current_state;

    case (current_state)
        IDLE: begin
            if (in[3] == 1'b1) begin
                next_state = BYTE1; // Transition to BYTE1 when in[3] = 1
            end
        end

        BYTE1: begin
            next_state = BYTE2; // Move to BYTE2 after receiving first byte
        end

        BYTE2: begin
            next_state = BYTE3; // Move to BYTE3 after receiving second byte
        end

        BYTE3: begin
            next_state = IDLE; // Move back to IDLE after third byte
        end
    endcase
end

endmodule