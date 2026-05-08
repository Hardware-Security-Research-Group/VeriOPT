module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Define the states of the Finite State Machine (FSM)
parameter IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3, ERROR = 2'd4;
reg [1:0] state; // Define the state register

// Define the data counter register
reg [2:0] data_counter;

// Implement the state transitions and reset logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the state, data counter, and done signal when reset is high
        state <= IDLE;
        data_counter <= 0;
        done <= 0; // Reset the done signal
    end else begin
        case (state)
            IDLE: begin
                // Transition from IDLE to START when in is 0
                if (!in) begin
                    state <= START;
                    // Reset the done signal when transitioning out of IDLE state
                    done <= 0; // Fix: Reset the done signal
                    data_counter <= 0; // Reset the data counter
                end else begin
                    // Stay in IDLE state if in is 1
                    state <= IDLE;
                    data_counter <= 0; // Reset the data counter
                    done <= 0; // Reset the done signal
                end
            end
            START: begin
                // Transition from START to DATA
                state <= DATA;
                data_counter <= 1; // Initialize the data counter
                // Reset the done signal when transitioning out of START state
                done <= 0; // Fix: Reset the done signal
            end
            DATA: begin
                // Transition from DATA to STOP when 8 data bits have been received
                if (data_counter == 8) begin
                    state <= STOP;
                    // Reset the done signal when transitioning out of DATA state
                    done <= 0; // Fix: Reset the done signal
                end else begin
                    // Increment the data counter and stay in DATA state
                    data_counter <= data_counter + 1;
                    // Reset the done signal when staying in DATA state
                    done <= 0; // Fix: Reset the done signal
                end
            end
            STOP: begin
                // Transition from STOP to IDLE when in is 1 (stop bit verified)
                if (in) begin
                    state <= IDLE;
                    data_counter <= 0; // Reset the data counter
                    done <= 1; // Set the done signal
                end else begin
                    // Transition from STOP to ERROR when in is 0 (stop bit not verified)
                    state <= ERROR;
                    done <= 0; // Reset the done signal
                    data_counter <= 0; // Reset the data counter
                end
            end
            ERROR: begin
                // Transition from ERROR to IDLE when in is 1 (stop bit detected)
                if (in) begin
                    state <= IDLE;
                    data_counter <= 0; // Reset the data counter
                    done <= 0; // Reset the done signal
                end else begin
                    // Stay in ERROR state if in is 0
                    state <= ERROR;
                    done <= 0; // Reset the done signal
                    data_counter <= 0; // Reset the data counter
                end
            end
        endcase
    end
end

endmodule