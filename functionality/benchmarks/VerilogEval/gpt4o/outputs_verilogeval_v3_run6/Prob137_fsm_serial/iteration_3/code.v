module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

// Parameters for the FSM states
parameter IDLE  = 3'b000;
parameter START = 3'b001;
parameter DATA  = 3'b010;
parameter STOP  = 3'b011;
parameter ERROR = 3'b100;

// State register to hold the current state
reg [2:0] state;

// Counter to count the number of data bits received
reg [3:0] bit_count;

// Temporary register to control the timing of the done signal
reg done_temp;

// Always block for the state machine logic
always @(posedge clk) begin
    // Reset Logic: Ensure all registers are properly initialized
    if (reset) begin
        state <= IDLE;       // Reset the state to IDLE
        bit_count <= 4'b0;   // Reset the bit counter
        done <= 1'b0;        // Reset the done signal
        done_temp <= 1'b0;   // Reset the temporary done signal
    end else begin
        // State Transitions
        case (state)
            IDLE: begin
                // If start bit (0) detected, move to START state
                if (in == 1'b0) begin
                    state <= START;
                end
                done <= 1'b0;  // Ensure done is de-asserted in IDLE
            end
            
            START: begin
                // Transition to DATA state
                state <= DATA;
                bit_count <= 4'b0;  // Reset bit count for data reception
            end
            
            DATA: begin
                // Increment bit_count for each data bit
                bit_count <= bit_count + 1'b1;
                // If 8 data bits received, prepare to check stop bit
                if (bit_count == 4'd8) begin
                    state <= STOP;
                end
            end
            
            STOP: begin
                // Check for valid stop bit (1)
                if (in == 1'b1) begin
                    done_temp <= 1'b1;  // Set temporary done to indicate successful byte reception
                    state <= IDLE;      // Go back to IDLE for next byte
                end else begin
                    state <= ERROR;     // Go to ERROR if stop bit is incorrect
                end
            end
            
            ERROR: begin
                // Wait for a valid stop bit to return to IDLE state
                if (in == 1'b1) begin
                    state <= IDLE;
                end
            end
            
            default: state <= IDLE;  // Default state fallback
        endcase
    end
end

// Always block to control the timing of the done signal
always @(posedge clk) begin
    done <= done_temp; // Assign the temporary done to the actual done output
    done_temp <= 1'b0;  // Clear the temporary done signal after one clock cycle
end

endmodule