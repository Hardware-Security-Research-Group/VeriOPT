module TopModule (
    input wire clk,
    input wire in,
    input wire reset,
    output reg [7:0] out_byte,
    output reg done
);

// Parameters for state encoding
parameter IDLE  = 3'b000;
parameter START = 3'b001;
parameter DATA  = 3'b010;
parameter STOP  = 3'b011;
parameter DONE  = 3'b100;

// Registers to hold the current state and data
reg [2:0] state;
reg [2:0] bit_count;
reg [7:0] shift_reg;

// State Machine Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset Logic
        // Ensure all registers are reset appropriately
        state <= IDLE;
        bit_count <= 3'b000;
        shift_reg <= 8'b00000000;
        done <= 1'b0;
        out_byte <= 8'b00000000;
    end else begin
        case (state)
            IDLE: begin
                if (in == 1'b0) begin
                    // Fix: Detect start bit
                    // Transition to START state on start bit detection
                    state <= START;
                end
                // Fix: Ensure done is de-asserted
                done <= 1'b0;
            end

            START: begin
                if (in == 1'b0) begin
                    // Fix: Confirm start bit and move to DATA state
                    state <= DATA;
                    bit_count <= 3'b000;
                end else begin
                    // Fix: If not start bit, return to IDLE
                    state <= IDLE;
                end
            end

            DATA: begin
                // Fix: Shift in the data bits
                shift_reg <= {in, shift_reg[7:1]};
                bit_count <= bit_count + 1;
                if (bit_count == 3'b111) begin
                    // Fix: After 8 bits, move to STOP state
                    state <= STOP;
                end
            end

            STOP: begin
                if (in == 1'b1) begin
                    // Fix: Correct stop bit, move to DONE state
                    state <= DONE;
                end else begin
                    // Fix: Incorrect stop bit, return to IDLE
                    state <= IDLE;
                end
            end

            DONE: begin
                // Fix: Assert done and output the received byte
                done <= 1'b1;
                out_byte <= shift_reg;
                // Fix: Return to IDLE to process the next byte
                state <= IDLE;
            end
        endcase
    end
end

endmodule