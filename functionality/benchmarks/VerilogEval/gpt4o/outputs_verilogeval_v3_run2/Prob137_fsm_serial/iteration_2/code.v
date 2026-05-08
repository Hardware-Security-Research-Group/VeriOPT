module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

// Parameter Definition for FSM states
parameter IDLE = 3'd0,
          START = 3'd1,
          DATA = 3'd2,
          STOP = 3'd3,
          ERROR = 3'd4;

// Register Declaration
reg [2:0] state;        // Current state of the FSM
reg [2:0] bit_counter;  // Counter for the number of data bits received
reg [7:0] data_buffer;  // Temporary storage for the received 8 data bits

// State Machine Logic
always @(posedge clk) begin
    // Reset Logic
    if (reset) begin
        state <= IDLE;
        done <= 1'b0;
        bit_counter <= 3'd0;
        data_buffer <= 8'd0;
    end else begin
        // State Transitions
        case (state)
            IDLE: begin
                // Ensure `done` is deasserted in IDLE
                done <= 1'b0;
                // Check for the start bit (in == 0)
                if (in == 1'b0) begin
                    state <= START;
                end
            end
            
            START: begin
                // Confirm start bit and transition to DATA state
                if (in == 1'b0) begin
                    state <= DATA;
                    bit_counter <= 3'd0;
                end else begin
                    state <= ERROR;  // If not 0, transition to ERROR
                end
            end
            
            DATA: begin
                // Shift in the data bits
                data_buffer <= {in, data_buffer[7:1]};
                bit_counter <= bit_counter + 1;

                // Transition to STOP state after 8 data bits
                if (bit_counter == 3'd7) begin
                    state <= STOP;
                end
            end
            
            STOP: begin
                // Verify the stop bit (in == 1)
                if (in == 1'b1) begin
                    done <= 1'b1;  // Set done signal
                    state <= IDLE; // Return to IDLE
                end else begin
                    state <= ERROR; // If not 1, go to ERROR
                end
            end
            
            ERROR: begin
                // Ensure `done` is deasserted in ERROR
                done <= 1'b0;
                // Wait for the line to return to idle (in == 1)
                if (in == 1'b1) begin
                    state <= IDLE;
                end
            end
            
            default: state <= IDLE;
        endcase
    end
end

// Fix: Ensure `done` Signal is a One-Cycle Pulse
always @(posedge clk) begin
    if (reset) begin
        done <= 1'b0;
    end else if (state == STOP && in == 1'b1) begin
        done <= 1'b1;  // Assert done for one cycle
    end else begin
        done <= 1'b0;  // Deassert done in other states
    end
end

endmodule