module TopModule (
    input  wire clk,
    input  wire reset,
    input  wire in,
    output reg done
);

    // Parameters representing the states of the FSM
    parameter IDLE      = 2'b00;
    parameter START_BIT = 2'b01;
    parameter DATA_BITS = 2'b10;
    parameter STOP_BIT  = 2'b11;

    // Registers to hold the current state, bit counter, and received data byte
    reg [1:0] state;
    reg [3:0] bit_counter; // 4-bit counter to count up to 8 data bits
    reg [7:0] data_byte;   // 8-bit register to store the received data byte
    reg stop_bit_check;    // Flag to manage stop bit verification

    // State Machine Logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset all registers and state
            state       <= IDLE;
            bit_counter <= 4'b0000;
            data_byte   <= 8'b00000000;
            done        <= 1'b0;
            stop_bit_check <= 1'b0;
        end else begin
            case (state)
                // Idle State
                IDLE: begin
                    done <= 1'b0; // Ensure done signal is low in IDLE state
                    if (in == 1'b0) begin
                        // Fix: Transition to START_BIT state on detecting a start bit
                        state <= START_BIT;
                    end
                end

                // Start Bit State
                START_BIT: begin
                    // Fix: Transition to DATA_BITS state to start receiving data bits
                    state <= DATA_BITS;
                    bit_counter <= 4'b0000; // Reset bit counter
                end

                // Data Bits State
                DATA_BITS: begin
                    // Fix: Shift in the data bit and increment the counter
                    data_byte <= {in, data_byte[7:1]};
                    bit_counter <= bit_counter + 1;

                    if (bit_counter == 4'b0111) begin
                        // Fix: If 8 data bits are received, transition to STOP_BIT
                        state <= STOP_BIT;
                    end
                end

                // Stop Bit State
                STOP_BIT: begin
                    if (in == 1'b1 && !stop_bit_check) begin
                        // Fix: If stop bit is correct, set done and prepare to return to IDLE
                        done <= 1'b1;
                        stop_bit_check <= 1'b1; // Set flag to manage transition back to IDLE
                    end else if (stop_bit_check) begin
                        // Fix: Reset stop bit check and return to IDLE
                        done <= 1'b0;
                        stop_bit_check <= 1'b0;
                        state <= IDLE;
                    end else begin
                        // Fix: Wait in STOP_BIT until a correct stop bit is detected
                        done <= 1'b0;
                    end
                end

                default: state <= IDLE; // Default case for safety
            endcase
        end
    end

endmodule