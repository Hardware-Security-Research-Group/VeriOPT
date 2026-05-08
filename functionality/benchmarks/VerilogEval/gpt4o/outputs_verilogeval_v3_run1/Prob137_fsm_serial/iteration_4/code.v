module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

    // State declaration
    parameter IDLE = 2'b00;
    parameter START = 2'b01;
    parameter DATA = 2'b10;
    parameter STOP = 2'b11;

    // Register to hold the current state
    reg [1:0] state;
    
    // Register to count the number of data bits received
    reg [3:0] data_counter;

    // Sequential logic for state transitions and reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset logic to initialize state to IDLE, clear data_counter and done
            state <= IDLE;
            data_counter <= 4'd0;
            done <= 1'b0;
        end else begin
            // Fix: Clear done signal by default at the start of each cycle
            done <= 1'b0;
            case (state)
                IDLE: begin
                    // IDLE State: Wait for start bit
                    if (in == 1'b0) begin
                        // Start bit detected, move to START state
                        state <= START;
                    end
                end

                START: begin
                    // START State: Transition to DATA state to collect data bits
                    state <= DATA;
                    data_counter <= 4'd0; // Initialize data_counter
                end

                DATA: begin
                    // DATA State: Collect 8 data bits
                    data_counter <= data_counter + 1'b1;
                    if (data_counter == 4'd7) begin
                        // Fix: Transition to STOP state after 8 data bits
                        state <= STOP;
                    end
                end

                STOP: begin
                    // STOP State: Verify stop bit
                    if (in == 1'b1) begin
                        // Fix: Correct stop bit detected, set done and return to IDLE
                        done <= 1'b1;
                        state <= IDLE;
                    end else begin
                        // Incorrect stop bit, remain in STOP state
                        state <= STOP;
                    end
                end

                default: begin
                    // Default case to handle unexpected states
                    state <= IDLE;
                    data_counter <= 4'd0;
                end
            endcase
        end
    end

endmodule