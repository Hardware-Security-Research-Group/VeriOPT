module TopModule (
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte, // 8-bit output for the received byte
    output reg done // Indicates a byte has been correctly received
);

// Parameter Definitions for States
parameter IDLE = 2'b00;  // Idle state
parameter START = 2'b01; // Start bit detected
parameter DATA = 2'b10;  // Receiving data bits
parameter STOP = 2'b11;  // Stop bit verification

// Register Declarations
reg [1:0] state, next_state; // Current and next state of the FSM
reg [2:0] bit_count; // Counter for number of data bits received
reg [7:0] shift_reg; // Shift register to store incoming data bits

// State Machine Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Initialize state and registers on reset
        state <= IDLE;
        bit_count <= 3'b000;
        shift_reg <= 8'b00000000;
        out_byte <= 8'b00000000;
        done <= 1'b0;
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// State Transitions and Output Logic
always @(*) begin
    // Default assignments
    next_state = state;
    done = 1'b0;
    
    case (state)
        IDLE: begin
            // Wait for start bit (0)
            if (in == 1'b0) begin
                next_state = START;
            end
        end
        
        START: begin
            // Transition to DATA state, reset bit count
            next_state = DATA;
            bit_count = 3'b000;
        end
        
        DATA: begin
            // Shift in data bits
            shift_reg = {in, shift_reg[7:1]};
            bit_count = bit_count + 1;
            if (bit_count == 3'b111) begin // After 8 data bits
                next_state = STOP;
            end else begin
                next_state = DATA;
            end
        end
        
        STOP: begin
            // Verify stop bit (1)
            if (in == 1'b1) begin
                out_byte = shift_reg; // Update output byte
                done = 1'b1;          // Indicate done
                next_state = IDLE;    // Go back to IDLE state
            end else begin
                next_state = STOP;    // Stay in STOP until in becomes 1
            end
        end
    endcase
end

endmodule