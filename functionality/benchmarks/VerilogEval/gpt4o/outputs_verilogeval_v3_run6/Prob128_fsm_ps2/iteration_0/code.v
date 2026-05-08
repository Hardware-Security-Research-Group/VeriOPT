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

// Registers to hold the current state and next state
reg [1:0] current_state, next_state;

// Byte counter to track the number of bytes received in the current message
reg [1:0] byte_counter;

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // On reset, set the state to IDLE and reset the byte counter
        current_state <= IDLE;
        byte_counter <= 2'b00;
    end else begin
        // Update the current state to the next state every clock cycle
        current_state <= next_state;
        
        // Update the byte counter based on the current state
        if (current_state == BYTE1_RECEIVED || current_state == BYTE2_RECEIVED) begin
            byte_counter <= byte_counter + 1;
        end else if (current_state == IDLE) begin
            byte_counter <= 2'b00;
        end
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
            // After the third byte, signal done and return to IDLE
            next_state = IDLE;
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
        // Set done high after the third byte is detected
        if (current_state == BYTE2_RECEIVED && byte_counter == 2'b10) begin
            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end
end

endmodule