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

// Step 6: Register to keep track of the number of bytes received
reg [1:0] byte_counter;

// Step 1: Declare the module with input and output ports
// Already done in the module declaration

// Step 3: Implement the state transition logic for the FSM
always @(posedge clk) begin
    if (reset) begin
        current_state <= IDLE; // Reset the state to IDLE
        byte_counter <= 2'b00; // Reset byte counter
    end else begin
        current_state <= next_state; // Update state
    end
end

// Step 4: Determine the next state logic
always @(*) begin
    // Default next state is the current state
    next_state = current_state;
    done = 1'b0; // Default done signal to 0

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
            done = 1'b1; // Signal done after third byte
            next_state = IDLE; // Move back to IDLE
        end
    endcase
end

// Note: Step 5 is combined with Step 4 in this case for output logic

// Step 7: Assign the done signal
// Already done in the always block responsible for next state logic

endmodule