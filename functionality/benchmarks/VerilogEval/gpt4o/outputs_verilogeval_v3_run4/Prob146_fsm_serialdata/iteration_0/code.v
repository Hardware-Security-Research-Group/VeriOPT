module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// State Definitions
parameter IDLE = 2'b00;
parameter START = 2'b01;
parameter DATA = 2'b10;
parameter STOP = 2'b11;

// Registers and Wires
reg [1:0] state, next_state;
reg [7:0] data_reg;      // Register to hold the received byte
reg [3:0] bit_count;     // Counter to track number of data bits received

// Sequential Logic: State Transition and Output Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset Logic: Set everything to initial values
        state <= IDLE;
        data_reg <= 8'b0;
        bit_count <= 4'b0;
        out_byte <= 8'b0;
        done <= 1'b0;
    end else begin
        // State Transition
        state <= next_state;

        // State-specific Logic
        case (state)
            IDLE: begin
                // Wait for the start bit (in == 0)
                if (in == 1'b0) begin
                    next_state <= START;
                end else begin
                    next_state <= IDLE;
                end
            end

            START: begin
                // Transition to DATA state to receive bits
                next_state <= DATA;
                bit_count <= 4'b0;  // Initialize bit counter
            end

            DATA: begin
                // Shift in the data bits
                data_reg <= {in, data_reg[7:1]};
                bit_count <= bit_count + 1'b1;

                // Check if 8 bits are received
                if (bit_count == 4'b1000) begin
                    next_state <= STOP;
                end else begin
                    next_state <= DATA;
                end
            end

            STOP: begin
                // Verify the stop bit (in == 1)
                if (in == 1'b1) begin
                    done <= 1'b1;         // Signal that a byte is correctly received
                    out_byte <= data_reg; // Output the received byte
                    next_state <= IDLE;   // Return to IDLE to wait for the next byte
                end else begin
                    done <= 1'b0;
                    next_state <= STOP;   // Stay in STOP state until correct stop bit
                end
            end

            default: begin
                next_state <= IDLE;
            end
        endcase
    end
end

endmodule