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

// Step 3: Implement the state transitions
reg [3:0] state; // current state
reg [3:0] nextState; // next state
reg [2:0] dataCounter; // counter for data bits
reg [7:0] data; // storage for received data bits

// Step 4: Implement the data bit counter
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
                    nextState <= START;
                    dataCounter <= 3'd0;
                    data <= 8'd0;
                end else begin
                    nextState <= IDLE;
                end
            end
            START: begin
                // Step 2: Transition from START to DATA when data bit is received
                nextState <= DATA;
                dataCounter <= 3'd1;
                data[0] <= in;
            end
            DATA: begin
                // Step 4: Update dataCounter and data based on current state and input in
                if (dataCounter < 3'd8) begin
                    nextState <= DATA;
                    dataCounter <= dataCounter + 1'd1;
                    data[dataCounter] <= in;
                end else begin
                    nextState <= STOP;
                end
            end
            STOP: begin
                // Step 5: Implement the stop bit verification
                if (in) begin
                    nextState <= IDLE;
                    done <= 1'd1; // Step 6: Generate the done signal
                end else begin
                    nextState <= ERROR;
                end
            end
            ERROR: begin
                // Step 2: Transition from ERROR to IDLE when stop bit is received
                if (in) begin
                    nextState <= IDLE;
                end else begin
                    nextState <= ERROR;
                end
            end
            default: begin
                nextState <= IDLE;
            end
        endcase
        state <= nextState;
    end
end

endmodule