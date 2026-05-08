module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// Parameters for FSM states
parameter IDLE = 2'b00;
parameter START = 2'b01;
parameter DATA = 2'b10;
parameter STOP = 2'b11;

// Registers to hold state, data bits, and count
reg [1:0] state;
reg [2:0] bit_count; // To count the 8 data bits
reg [7:0] shift_reg; // To shift in the incoming data bits

// State and Registers Initialization
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
        bit_count <= 3'b000;
        shift_reg <= 8'b00000000;
        out_byte <= 8'b00000000;
        done <= 1'b0;
    end else begin
        // FSM Implementation
        case (state)
            IDLE: begin
                // IDLE State: Wait for the start bit (in == 0)
                done <= 1'b0; // Clear done signal
                if (in == 1'b0) begin
                    state <= START; // Transition to START state
                end
            end

            START: begin
                // START State: Transition to DATA state
                state <= DATA;
                bit_count <= 3'b000; // Initialize bit counter for data bits
            end

            DATA: begin
                // DATA State: Shift in data bits
                shift_reg <= {in, shift_reg[7:1]}; // Shift in LSB first
                bit_count <= bit_count + 1'b1;
                if (bit_count == 3'b111) begin
                    state <= STOP; // Transition to STOP state after 8 bits
                end
            end

            STOP: begin
                // STOP State: Verify the stop bit (in == 1)
                if (in == 1'b1) begin
                    out_byte <= shift_reg; // Capture the received byte
                    done <= 1'b1; // Set done signal
                    state <= IDLE; // Return to IDLE state
                end else begin
                    // Fix: Transition back to IDLE if stop bit is incorrect
                    state <= IDLE; 
                end
            end

            default: begin
                state <= IDLE; // Default to IDLE state
            end
        endcase
    end
end

endmodule