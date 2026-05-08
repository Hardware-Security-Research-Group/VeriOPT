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

// Step 1: Module Declaration
// The module is declared with the specified input and output ports

// Step 2: State Machine Logic
// Always block for state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Step 5: Clock and Reset Handling
        // Synchronous reset: Initialize state and registers
        state <= IDLE;
        bit_count <= 3'b000;
        shift_reg <= 8'b00000000;
        done <= 1'b0;
    end else begin
        case (state)
            // Step 3: State Transitions
            IDLE: begin
                if (in == 1'b0) begin
                    // Waiting for start bit
                    state <= START;
                end
            end

            START: begin
                if (in == 1'b0) begin
                    // Confirming start bit, move to DATA state
                    state <= DATA;
                    bit_count <= 3'b000;
                end else begin
                    // If not start bit, return to IDLE
                    state <= IDLE;
                end
            end

            DATA: begin
                // Shift in the data bits
                shift_reg <= {in, shift_reg[7:1]};
                bit_count <= bit_count + 1;
                if (bit_count == 3'b111) begin
                    // After 8 bits, move to STOP state
                    state <= STOP;
                end
            end

            STOP: begin
                if (in == 1'b1) begin
                    // Checking stop bit, move to DONE state
                    state <= DONE;
                end else begin
                    // If stop bit is incorrect, wait for next start condition
                    state <= IDLE;
                end
            end

            DONE: begin
                // Step 4: Output Logic
                // Assert done and output the received byte
                done <= 1'b1;
                out_byte <= shift_reg;
                // Return to IDLE to process the next byte
                state <= IDLE;
            end
        endcase
    end
end

endmodule