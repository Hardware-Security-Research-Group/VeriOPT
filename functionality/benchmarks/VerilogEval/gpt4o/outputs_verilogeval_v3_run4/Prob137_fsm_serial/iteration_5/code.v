// Verilog module for detecting byte reception with start and stop bits

module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

// Parameter definitions for FSM states
parameter IDLE = 3'b000;
parameter START_BIT = 3'b001;
parameter DATA_BITS = 3'b010;
parameter STOP_BIT = 3'b011;
parameter ERROR = 3'b100; // ERROR state to handle incorrect stop bit

// Registers for state machine and bit counter
reg [2:0] state; // State width to accommodate ERROR state
reg [3:0] bit_counter;
reg done_reg;

// State transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // State reset
        state <= IDLE;
        bit_counter <= 4'd0;
        done_reg <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // IDLE state: wait for start bit (0)
                done_reg <= 1'b0;
                if (in == 1'b0) begin
                    state <= START_BIT;
                end
            end
            
            START_BIT: begin
                // START_BIT state: proceed to data bit collection
                state <= DATA_BITS;
                bit_counter <= 4'd0;
            end
            
            DATA_BITS: begin
                // DATA_BITS state: collect 8 data bits
                if (bit_counter < 7) begin // Adjusted to ensure 8 bits are counted
                    bit_counter <= bit_counter + 1;
                end else begin
                    state <= STOP_BIT;
                    bit_counter <= 0; // Reset counter for next byte
                end
            end
            
            STOP_BIT: begin
                // STOP_BIT state: verify stop bit (1)
                if (in == 1'b1) begin
                    done_reg <= 1'b1; // Byte correctly received
                    state <= IDLE;
                end else begin
                    state <= ERROR; // Move to ERROR state if stop bit is incorrect
                end
            end

            ERROR: begin
                // ERROR state: wait for a valid stop bit
                if (in == 1'b1) begin
                    state <= IDLE; // Transition back to IDLE on valid stop bit
                end
            end
            
            default: begin
                state <= IDLE; // Default case: reset to IDLE
            end
        endcase
    end
end

// Output logic for done signal
always @(posedge clk or posedge reset) begin
    if (reset) begin
        done <= 1'b0;
    end else begin
        done <= done_reg;
        if (done_reg) begin
            done_reg <= 1'b0; // Reset done_reg after setting done
        end
    end
end

endmodule