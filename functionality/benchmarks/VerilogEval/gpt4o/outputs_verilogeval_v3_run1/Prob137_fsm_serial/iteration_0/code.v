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
            // Reset logic: Set state to IDLE and clear data_counter
            state <= IDLE;
            data_counter <= 4'd0;
            done <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // IDLE State: Wait for start bit
                    done <= 1'b0; // Clear done signal
                    if (in == 1'b0) begin
                        // Start bit detected, move to START state
                        state <= START;
                    end
                end

                START: begin
                    // START State: Move to DATA state to collect data bits
                    state <= DATA;
                    data_counter <= 4'd0; // Initialize data_counter
                end

                DATA: begin
                    // DATA State: Collect 8 data bits
                    if (data_counter < 4'd8) begin
                        data_counter <= data_counter + 1'b1;
                    end else begin
                        // All 8 data bits received, move to STOP state
                        state <= STOP;
                    end
                end

                STOP: begin
                    // STOP State: Verify stop bit
                    if (in == 1'b1) begin
                        // Stop bit is correct, signal done and go to IDLE
                        done <= 1'b1;
                        state <= IDLE;
                    end else begin
                        // Incorrect stop bit, stay in STOP state
                        done <= 1'b0;
                    end
                end

                default: begin
                    // Default case to handle unexpected states
                    state <= IDLE;
                    done <= 1'b0;
                    data_counter <= 4'd0;
                end
            endcase
        end
    end

endmodule