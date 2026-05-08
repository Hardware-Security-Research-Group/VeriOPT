// Verilog module for detecting byte reception with start and stop bits

module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

// Parameter definitions for FSM states
parameter IDLE = 2'b00;
parameter START_BIT = 2'b01;
parameter DATA_BITS = 2'b10;
parameter STOP_BIT = 2'b11;

// Registers for state machine and bit counter
reg [1:0] state;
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
                if (bit_counter < 8) begin
                    bit_counter <= bit_counter + 1;
                end else begin
                    state <= STOP_BIT;
                end
            end
            
            STOP_BIT: begin
                // STOP_BIT state: verify stop bit (1)
                if (in == 1'b1) begin
                    done_reg <= 1'b1; // Byte correctly received
                    state <= IDLE;
                end else begin
                    state <= IDLE; // Error, go to IDLE to resync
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
    end
end

endmodule