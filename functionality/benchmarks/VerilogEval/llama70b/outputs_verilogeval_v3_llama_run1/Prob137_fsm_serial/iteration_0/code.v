module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// Step 1: Define the module interface and parameters
parameter DATA_BITS = 8; // number of data bits
reg [2:0] state; // current state
reg [2:0] next_state; // next state
reg [DATA_BITS-1:0] data_counter; // counter for data bits
reg start_bit_detected; // flag for start bit detection

// Step 2: Design the finite state machine (FSM)
// Define the states
parameter IDLE = 3'b000; // idle state
parameter START = 3'b001; // start state
parameter DATA = 3'b010; // data state
parameter STOP = 3'b011; // stop state
parameter ERROR = 3'b100; // error state

// Step 3: Implement the state machine logic
always @(posedge clk or negedge reset) begin
    // Step 5: Add a synchronous reset
    if (~reset) begin
        state <= IDLE; // reset state to idle
        data_counter <= 0; // reset data counter
        start_bit_detected <= 0; // reset start bit flag
        done <= 0; // reset done signal
    end else begin
        case (state)
            IDLE: begin
                // Step 2: Transition from idle to start state
                if (~in) begin // start bit detected
                    next_state <= START;
                    start_bit_detected <= 1;
                end else begin
                    next_state <= IDLE;
                end
            end
            START: begin
                // Step 2: Transition from start to data state
                next_state <= DATA;
            end
            DATA: begin
                // Step 2: Transition from data to stop state
                if (data_counter == DATA_BITS-1) begin
                    next_state <= STOP;
                end else begin
                    next_state <= DATA;
                end
                data_counter <= data_counter + 1; // increment data counter
            end
            STOP: begin
                // Step 2: Transition from stop to idle state
                if (in) begin // stop bit detected
                    next_state <= IDLE;
                    done <= 1; // set done signal
                end else begin
                    next_state <= ERROR; // error state
                end
            end
            ERROR: begin
                // Step 2: Transition from error to idle state
                if (in) begin // stop bit detected
                    next_state <= IDLE;
                end else begin
                    next_state <= ERROR;
                end
            end
        endcase
        state <= next_state; // update state
    end
end

// Step 4: Implement the done signal logic
always @(posedge clk) begin
    if (state == IDLE) begin
        done <= 0; // reset done signal when in idle state
    end
end

endmodule