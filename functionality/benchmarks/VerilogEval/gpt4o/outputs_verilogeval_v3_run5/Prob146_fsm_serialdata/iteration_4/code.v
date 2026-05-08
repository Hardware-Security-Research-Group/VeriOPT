module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

    // Define State Parameters
    parameter IDLE = 3'b000,
              START = 3'b001,
              DATA = 3'b010,
              STOP = 3'b011,
              VALIDATE = 3'b100; // New state for validation

    reg [2:0] state; // Expanded state to accommodate new states
    reg [2:0] bit_count; // Counter for data bits
    reg [7:0] shift_reg; // Register to store incoming byte
    reg [1:0] in_sync; // Double flip-flop for input synchronization
    reg done_temp; // Temporary register for done signal

    // Fix: Double flip-flop to synchronize the input
    always @(posedge clk) begin
        in_sync <= {in_sync[0], in};
    end

    // FSM Logic Implementation with Fixes
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset Logic
            state <= IDLE;
            bit_count <= 3'b000;
            shift_reg <= 8'b00000000;
            done <= 1'b0;
            done_temp <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for the start bit
                    done <= 1'b0; // Ensure done is reset
                    if (in_sync[1] == 1'b0) begin
                        state <= START;
                    end
                end

                START: begin
                    // Check for start bit
                    if (in_sync[1] == 1'b1) begin
                        state <= IDLE; // False start, return to IDLE
                    end else begin
                        state <= DATA;
                        bit_count <= 3'b000;
                    end
                end

                DATA: begin
                    // Shift in the data bits
                    shift_reg <= {in_sync[1], shift_reg[7:1]};
                    if (bit_count == 3'b111) begin
                        state <= VALIDATE; // Transition to VALIDATE state
                    end else begin
                        bit_count <= bit_count + 1'b1;
                    end
                end

                VALIDATE: begin
                    // Validate transition before STOP
                    state <= STOP;
                end

                STOP: begin
                    // Verify the stop bit
                    if (in_sync[1] == 1'b1) begin
                        out_byte <= shift_reg;
                        done_temp <= 1'b1; // Use temporary done register
                        state <= IDLE; // Return to IDLE after processing stop bit
                    end else begin
                        // If stop bit is incorrect, clear shift_reg and reset bit_count
                        shift_reg <= 8'b00000000;
                        bit_count <= 3'b000;
                        state <= IDLE; // Return to IDLE
                    end
                end

                default: state <= IDLE; // Default case to catch errors
            endcase

            // Update done signal based on temporary register
            done <= done_temp;
            done_temp <= 1'b0; // Reset temporary done register
        end
    end
endmodule