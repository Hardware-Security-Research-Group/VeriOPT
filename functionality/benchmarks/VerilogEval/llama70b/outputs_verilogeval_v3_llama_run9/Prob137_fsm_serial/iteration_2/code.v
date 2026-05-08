// Step 1: Define the module interface
module TopModule(
    input clk, // clock signal
    input reset, // active-high synchronous reset signal
    input in, // serial input signal (1-bit)
    output reg done // output signal indicating that a byte has been correctly received (1-bit)
);

// Step 2: Determine the finite state machine (FSM) states
reg [2:0] state; // current state of the FSM
parameter IDLE = 3'b000; // waiting for a start bit
parameter START = 3'b001; // received a start bit, waiting for data bits
parameter DATA = 3'b010; // receiving data bits
parameter STOP = 3'b011; // waiting for a stop bit
parameter ERROR = 3'b100; // stop bit not received, waiting for a stop bit before attempting to receive the next byte

// Step 3: Implement the FSM state transitions
reg [7:0] data_count; // count of data bits received

// Step 4: Implement the output logic
// Fix: Set done to 1 when a complete byte is received, including the start bit, data bits, and stop bit
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        data_count <= 8'd0;
        done <= 1'b0; // Reset done to 0
    end else begin
        // Update the state based on the current state and input signal
        case (state)
            IDLE: begin
                if (in == 1'b0) begin
                    // Received a start bit, transition to START state
                    state <= START;
                    data_count <= 8'd0;
                end else begin
                    // Stay in IDLE state
                    state <= IDLE;
                end
            end
            START: begin
                // Stay in START state for one clock cycle
                state <= DATA;
            end
            DATA: begin
                // Receive data bits
                data_count <= data_count + 1;
                if (data_count == 8'd8) begin
                    // Received all data bits, transition to STOP state
                    state <= STOP;
                end else begin
                    // Stay in DATA state
                    state <= DATA;
                end
            end
            STOP: begin
                if (in == 1'b1) begin
                    // Received a stop bit, transition to IDLE state and set done to 1
                    state <= IDLE;
                    done <= 1'b1; // Fix: Set done to 1 when a complete byte is received
                end else begin
                    // Transition to ERROR state
                    state <= ERROR;
                end
            end
            ERROR: begin
                if (in == 1'b1) begin
                    // Received a stop bit, transition to IDLE state
                    state <= IDLE;
                    done <= 1'b0; // Fix: Reset done to 0 in ERROR state
                end else begin
                    // Stay in ERROR state
                    state <= ERROR;
                    done <= 1'b0; // Fix: Reset done to 0 in ERROR state
                end
            end
        endcase
    end
end

// Fix: Reset done to 0 when not in STOP state
always @(*) begin
    if (state != STOP || in != 1'b1) begin
        done <= 1'b0; // Fix: Reset done to 0 when not in STOP state
    end
end

endmodule