`timescale 1ns/1ns

// Implementation Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// Implementation Step 2: Define the states of the FSM
parameter IDLE = 3'd0;
parameter START = 3'd1;
parameter DATA = 3'd2;
parameter STOP = 3'd3;
parameter ERROR = 3'd4;

reg [2:0] state;
reg [2:0] next_state;
reg [2:0] data_count; // Counter to keep track of the number of data bits received

// Implementation Step 3: Implement the state transitions
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        // Implementation Step 6: Implement the active-high synchronous reset
        state <= IDLE;
        out_byte <= 8'd0;
        done <= 1'b0;
        data_count <= 3'd0; // Reset the data count
    end else begin
        state <= next_state;
        case (next_state)
            IDLE, START: begin
                // Implementation Step 3: Reset the out_byte register in the IDLE and START states
                out_byte <= 8'd0;
                data_count <= 3'd0; // Reset the data count
            end
            ERROR: begin
                // Implementation Step 3: Reset the out_byte register and the done signal in the ERROR state
                out_byte <= 8'd0;
                done <= 1'b0;
            end
        endcase
    end
end

// Implementation Step 3: Implement the state transitions
always @(*) begin
    case (state)
        IDLE: begin
            // Implementation Step 3: Transition from Idle to Start when the input bit is 0 (start bit)
            if (in == 1'b0) begin
                next_state <= START;
            end else begin
                next_state <= IDLE;
            end
        end
        START: begin
            // Implementation Step 3: Transition from Start to Data
            next_state <= DATA;
        end
        DATA: begin
            // Implementation Step 4: Implement the logic for receiving the data bits
            // Shift the received bit into the out_byte register
            // Fix: Shift the out_byte signal to the left by one bit and add the new bit to the least significant bit
            out_byte <= {out_byte[6:0], in};
            data_count <= data_count + 1'd1; // Increment the data count
            // Implementation Step 3: Transition from Data to Stop after receiving all 8 data bits
            if (data_count == 3'd7) begin
                next_state <= STOP;
            end else begin
                next_state <= DATA;
            end
        end
        STOP: begin
            // Implementation Step 5: Implement the logic for verifying the stop bit
            if (in == 1'b1) begin
                // Stop bit received, assert the done signal and transition to the Idle state
                // Fix: Assert the done signal when the stop bit is received
                done <= 1'b1;
                next_state <= IDLE;
            end else begin
                // Stop bit not received, transition to the Error state
                next_state <= ERROR;
            end
        end
        ERROR: begin
            // Implementation Step 3: Transition from Error to Idle when a stop bit is received
            if (in == 1'b1) begin
                next_state <= IDLE;
            end else begin
                next_state <= ERROR;
            end
        end
        default: begin
            next_state <= IDLE;
        end
    endcase
end

// Implementation Step 7: Implement the output logic
always @(posedge clk) begin
    // Fix: De-assert the done signal when it is not being used
    if (state != STOP || in != 1'b1) begin
        done <= 1'b0;
    end
end

endmodule