// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Step 2: Identify the States of the Finite State Machine
parameter IDLE = 2'd0;
parameter START_BIT_DETECTED = 2'd1;
parameter DATA_BITS_BEING_RECEIVED = 2'd2;
parameter STOP_BIT_VERIFICATION = 2'd3;

// Step 3: Implement the State Transition Logic
reg [1:0] state;
reg [2:0] data_bit_counter;

// Step 4: Implement the Data Bit Counter
always @(posedge clk or negedge reset) begin
    // Step 7: Implement the Reset Logic
    if (~reset) begin
        state <= IDLE;
        data_bit_counter <= 0;
        done <= 0;
    end else begin
        // Step 3: Implement the State Transition Logic
        case (state)
            IDLE: begin
                // Transition from Idle to Start bit detected when 'in' is 0
                if (~in) begin
                    state <= START_BIT_DETECTED;
                end else begin
                    state <= IDLE;
                end
            end
            START_BIT_DETECTED: begin
                // Transition from Start bit detected to Data bits being received
                // Fix: Added condition to check if 'in' is 1 before transitioning to DATA_BITS_BEING_RECEIVED
                if (in) begin
                    state <= DATA_BITS_BEING_RECEIVED;
                end else begin
                    state <= START_BIT_DETECTED;
                end
            end
            DATA_BITS_BEING_RECEIVED: begin
                // Step 4: Implement the Data Bit Counter
                data_bit_counter <= data_bit_counter + 1;
                // Transition from Data bits being received to Stop bit verification
                // Fix: Added condition to check if data_bit_counter has reached 8 before transitioning to STOP_BIT_VERIFICATION
                if (data_bit_counter == 8) begin
                    state <= STOP_BIT_VERIFICATION;
                end else begin
                    state <= DATA_BITS_BEING_RECEIVED;
                end
            end
            STOP_BIT_VERIFICATION: begin
                // Step 5: Implement the Stop Bit Verification
                // Fix: Added condition to check if 'in' is 1 before setting done to 1 and transitioning to IDLE
                if (in) begin
                    // Step 6: Implement the Done Signal
                    done <= 1;
                    state <= IDLE;
                    data_bit_counter <= 0; // Reset data_bit_counter
                end else begin
                    // Fix: If 'in' is not 1, transition back to IDLE and reset data_bit_counter
                    state <= IDLE;
                    data_bit_counter <= 0; // Reset data_bit_counter
                end
            end
            default: begin
                // Fix: Added default state to handle any unexpected state values
                state <= IDLE;
            end
        endcase
        // Step 6: Implement the Done Signal
        if (state != STOP_BIT_VERIFICATION) begin
            done <= 0;
        end
        // Step 4: Implement the Data Bit Counter
        if (state == IDLE || state == START_BIT_DETECTED) begin
            data_bit_counter <= 0;
        end
    end
end

endmodule