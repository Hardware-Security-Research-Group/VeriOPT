`timescale 1ns/1ns

// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Step 2: Define the states of the finite state machine (FSM)
parameter IDLE = 4'd0, START_BIT = 4'd1, DATA_BIT = 4'd2, STOP_BIT = 4'd3;
reg [3:0] state, next_state;

// Step 3: Implement the state transition logic
reg [2:0] data_bit_count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic to reset the state, data_bit_count, and done registers
        state <= IDLE;
        data_bit_count <= 3'd0;
        done <= 1'b0;
    end else begin
        // Update state based on next_state
        state <= next_state;
        // Update data_bit_count only in DATA_BIT state
        if (next_state == DATA_BIT) begin
            // Fix: Increment data_bit_count only when input is 0 or 1
            if (in == 1'b0 || in == 1'b1) begin
                // Step 3: Implement the state transition logic for data bits
                if (data_bit_count == 3'd7) begin
                    data_bit_count <= 3'd0;
                end else begin
                    data_bit_count <= data_bit_count + 1'b1;
                end
            end
        end else begin
            // Fix: Reset data_bit_count in other states
            data_bit_count <= 3'd0;
        end
    end
end

always @(*) begin
    case (state)
        IDLE: begin
            // Step 3: Implement the state transition logic for idle state
            if (in == 1'b0) begin
                next_state = START_BIT;
            end else begin
                next_state = IDLE;
            end
        end
        START_BIT: begin
            // Step 3: Implement the state transition logic for start bit state
            next_state = DATA_BIT;
        end
        DATA_BIT: begin
            // Step 3: Implement the state transition logic for data bits state
            if (data_bit_count == 3'd7) begin
                next_state = STOP_BIT;
            end else begin
                next_state = DATA_BIT;
            end
        end
        STOP_BIT: begin
            // Step 3: Implement the state transition logic for stop bit state
            if (in == 1'b1) begin
                next_state = IDLE;
            end else begin
                // Fix: Wait until a valid stop bit is received
                next_state = STOP_BIT;
            end
        end
    endcase
end

// Step 4: Implement the output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset done signal when reset is asserted
        done <= 1'b0;
    end else if (state == STOP_BIT && in == 1'b1) begin
        // Fix: Set done to high when a byte is correctly received
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

endmodule