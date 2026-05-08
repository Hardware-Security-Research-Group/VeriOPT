// Step 1: Define the module interface and parameters
module TopModule (
    input  clk, 
    input  reset, 
    input  in, 
    output reg done
);

// Step 2: Design the finite state machine (FSM)
// Define the states required to implement the serial protocol receiver
parameter IDLE = 4'd0, START = 4'd1, DATA = 4'd2, STOP = 4'd3, ERROR = 4'd4;

reg [3:0] state; // current state
reg [2:0] dataCounter; // counter for data bits
reg [7:0] data; // storage for received data bits

// Step 3: Implement the state transitions
// Fix 1: Add reset logic to properly reset the dataCounter and state variables when the reset signal is high
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 7: Implement the synchronous reset
        state <= IDLE;
        dataCounter <= 3'd0;
        data <= 8'd0;
        done <= 1'd0;
    end else begin
        // Update state and dataCounter based on current state and input in
        case (state)
            IDLE: begin
                // Step 2: Transition from IDLE to START when start bit is received
                if (!in) begin
                    state <= START;
                    dataCounter <= 3'd0;
                    data <= 8'd0;
                end else begin
                    state <= IDLE;
                end
            end
            START: begin
                // Step 2: Transition from START to DATA when data bit is received
                state <= DATA;
                dataCounter <= 3'd1;
                data[0] <= in;
            end
            DATA: begin
                // Step 4: Update dataCounter and data based on current state and input in
                if (dataCounter < 3'd8) begin
                    state <= DATA;
                    dataCounter <= dataCounter + 1'd1;
                    // Fix 2: Shift the data bits to the left to store the new bit
                    data <= {data[6:0], in};
                end else begin
                    state <= STOP;
                end
            end
            STOP: begin
                // Step 5: Implement the stop bit verification
                if (in) begin
                    state <= IDLE;
                    // Fix 3: Generate the done signal when the state is STOP and the input in signal is 1
                    done <= 1'd1;
                end else begin
                    state <= ERROR;
                end
            end
            ERROR: begin
                // Step 2: Transition from ERROR to IDLE when stop bit is received
                if (in) begin
                    state <= IDLE;
                end else begin
                    state <= ERROR;
                end
            end
            default: begin
                state <= IDLE;
            end
        endcase
    end
end

// Step 6: Implement the done signal generation
// Fix 5: Add a check to ensure the done signal is not generated when the state is not STOP
always @(negedge clk) begin
    if (state != STOP) begin
        done <= 1'd0;
    end
end

endmodule