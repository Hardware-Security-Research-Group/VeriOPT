module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Step 1: Define the module and its ports
// Module TopModule with ports: clk, reset, in, done

// Step 2: Determine the states of the finite state machine
parameter IDLE = 2'd0;
parameter START = 2'd1;
parameter DATA = 2'd2;
parameter STOP = 2'd3;
parameter ERROR = 2'd4;
parameter DONE = 2'd5;

reg [1:0] state;
reg [2:0] data_count;

// Step 3: Define the state transitions
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Implement the synchronous reset
        state <= IDLE;
        data_count <= 0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Step 3: Transition from IDLE to START
                if (~in) begin
                    state <= START;
                end else begin
                    state <= IDLE;
                end
            end
            START: begin
                // Step 3: Transition from START to DATA
                state <= DATA;
            end
            DATA: begin
                // Step 3: Transition from DATA to STOP
                if (data_count == 7) begin
                    state <= STOP;
                end else begin
                    data_count <= data_count + 1;
                    state <= DATA;
                end
            end
            STOP: begin
                // Step 3: Transition from STOP to DONE or ERROR
                if (in) begin
                    state <= DONE;
                end else begin
                    state <= ERROR;
                end
            end
            ERROR: begin
                // Step 3: Transition from ERROR to IDLE
                if (in) begin
                    state <= IDLE;
                end else begin
                    state <= ERROR;
                end
            end
            DONE: begin
                // Step 5: Output the done signal
                done <= 1;
                state <= IDLE;
                data_count <= 0;
            end
        endcase
    end
end

endmodule