module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// Define FSM states
parameter IDLE = 2'b00, START = 2'b01, RECEIVE = 2'b10, STOP = 2'b11;

// Declare necessary registers
reg [1:0] state;
reg [2:0] bit_count;
reg [7:0] data_byte;
reg done_next; // Intermediate signal for done timing

// Implement the state machine with reset logic
always @(posedge clk) begin
    if (reset) begin
        // Reset all registers and outputs
        state <= IDLE;
        bit_count <= 3'd0;
        data_byte <= 8'd0;
        out_byte <= 8'd0;
        done <= 1'b0;
        done_next <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                done <= 1'b0; // Reset done signal
                if (in == 1'b0) begin
                    state <= START; // Transition to START state on start bit detection
                end
            end

            START: begin
                state <= RECEIVE; // Transition to RECEIVE state
                bit_count <= 3'd0; // Initialize bit_count for receiving data
            end

            RECEIVE: begin
                // Shift in data bits and increment bit count
                data_byte <= {in, data_byte[7:1]};
                if (bit_count == 3'd7) begin
                    state <= STOP; // Transition to STOP state after 8 bits
                end else begin
                    bit_count <= bit_count + 1'b1;
                end
            end

            STOP: begin
                if (in == 1'b1) begin
                    done_next <= 1'b1; // Prepare to assert done when stop bit is correct
                    out_byte <= data_byte; // Update out_byte with received data
                end
                // Always transition back to IDLE state
                state <= IDLE;
            end

        endcase

        // Update done signal for one clock cycle
        done <= done_next;
        if (state == IDLE) begin
            done_next <= 1'b0;
        end
    end
end

endmodule