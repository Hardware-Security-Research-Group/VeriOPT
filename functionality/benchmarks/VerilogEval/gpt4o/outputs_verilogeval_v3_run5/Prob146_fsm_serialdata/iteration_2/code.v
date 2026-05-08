module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

    // Define State Parameters
    parameter IDLE = 2'b00,
              START = 2'b01,
              DATA = 2'b10,
              STOP = 2'b11;

    reg [1:0] state; // Current state of the FSM
    reg [2:0] bit_count; // Counter for data bits
    reg [7:0] shift_reg; // Register to store incoming byte
    reg in_sync; // Synchronized input signal

    // Step 3: Synchronize the Input
    always @(posedge clk) begin
        in_sync <= in;
    end

    // Step 4: FSM Logic Implementation with Fixes
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Sub-step a: Reset Logic
            state <= IDLE;
            bit_count <= 3'b000;
            shift_reg <= 8'b00000000;
            done <= 1'b0;
        end else begin
            case (state)
                // Sub-step b: State Transitions and Data Processing
                IDLE: begin
                    // IDLE State: Wait for the start bit
                    done <= 1'b0; // Ensure done is reset
                    if (in_sync == 1'b0) begin
                        state <= START;
                    end
                end

                START: begin
                    // START State: Check the start bit
                    if (in_sync == 1'b1) begin
                        state <= IDLE; // False start, return to IDLE
                    end else begin
                        state <= DATA;
                        bit_count <= 3'b000;
                    end
                end

                DATA: begin
                    // DATA State: Shift in the data bits
                    shift_reg <= {in_sync, shift_reg[7:1]};
                    if (bit_count == 3'b111) begin
                        state <= STOP;
                    end else begin
                        bit_count <= bit_count + 1'b1;
                    end
                end

                STOP: begin
                    // STOP State: Verify the stop bit
                    if (in_sync == 1'b1) begin
                        out_byte <= shift_reg;
                        done <= 1'b1; // Assert done for one clock cycle
                        state <= IDLE; // Return to IDLE after processing stop bit
                    end else begin
                        // Fix: If stop bit is incorrect, clear shift_reg and reset bit_count
                        shift_reg <= 8'b00000000;
                        bit_count <= 3'b000;
                        state <= IDLE; // Return to IDLE
                    end
                end

                default: state <= IDLE; // Default case to catch errors
            endcase
        end
    end
endmodule