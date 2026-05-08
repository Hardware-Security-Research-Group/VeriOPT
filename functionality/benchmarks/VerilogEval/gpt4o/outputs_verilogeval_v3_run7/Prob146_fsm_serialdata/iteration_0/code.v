module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// Step 1: Define FSM states
parameter IDLE = 2'b00, START = 2'b01, RECEIVE = 2'b10, STOP = 2'b11;

// Step 2: Declare necessary registers
reg [1:0] state;
reg [2:0] bit_count;
reg [7:0] data_byte;

// Step 3: Implement the state machine with reset logic
always @(posedge clk) begin
    if (reset) begin
        // Reset all registers and outputs
        state <= IDLE;
        bit_count <= 3'd0;
        data_byte <= 8'd0;
        out_byte <= 8'd0;
        done <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                done <= 1'b0; // Step 4: Output logic for done
                if (in == 1'b0) begin
                    // Step 5: Transition to START state on start bit detection
                    state <= START;
                end
            end

            START: begin
                // Step 6: Transition to RECEIVE state and initialize bit_count
                state <= RECEIVE;
                bit_count <= 3'd0;
            end

            RECEIVE: begin
                // Step 7: Shift in data bits and increment bit count
                data_byte <= {in, data_byte[7:1]};
                if (bit_count == 3'd7) begin
                    // Step 8: Transition to STOP state after 8 bits
                    state <= STOP;
                end else begin
                    bit_count <= bit_count + 1'b1;
                end
            end

            STOP: begin
                if (in == 1'b1) begin
                    // Step 9: Verify stop bit, set done flag, and output byte
                    done <= 1'b1;
                    out_byte <= data_byte;
                end
                // Step 10: Transition back to IDLE state
                state <= IDLE;
            end

        endcase
    end
end

endmodule