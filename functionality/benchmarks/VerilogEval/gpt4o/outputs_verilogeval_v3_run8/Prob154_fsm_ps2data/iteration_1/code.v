module TopModule (
    input clk,              // Clock signal
    input reset,            // Active high synchronous reset signal
    input [7:0] in,         // 8-bit input data stream
    output reg [23:0] out_bytes, // 24-bit output for the message
    output reg done         // Signal indicating a complete message is received
);

// Step 2: Define states for the FSM
parameter IDLE = 2'b00, BYTE1 = 2'b01, BYTE2 = 2'b10, BYTE3 = 2'b11;
reg [1:0] state; // Register to hold the current state

// Registers to store the message bytes
reg [7:0] byte1, byte2, byte3;

// Fix: Add a temporary register to hold the output bytes
reg [23:0] temp_out_bytes;

// Step 3: Implement State Transitions
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure all registers are properly reset
        state <= IDLE;
        done <= 1'b0;
        byte1 <= 8'b0;
        byte2 <= 8'b0;
        byte3 <= 8'b0;
        out_bytes <= 24'b0;
        temp_out_bytes <= 24'b0; // Initialize the temporary output register
    end else begin
        case (state)
            IDLE: begin
                // Check for the message start condition
                if (in[3] == 1) begin
                    state <= BYTE1; // Move to BYTE1 state
                end
                done <= 1'b0; // Ensure done signal is low
            end
            BYTE1: begin
                byte1 <= in; // Store first byte
                state <= BYTE2; // Move to BYTE2 state
            end
            BYTE2: begin
                byte2 <= in; // Store second byte
                state <= BYTE3; // Move to BYTE3 state
            end
            BYTE3: begin
                byte3 <= in; // Store third byte
                temp_out_bytes <= {byte1, byte2, in}; // Fix: Prepare the complete message
                done <= 1'b1; // Signal that a complete message is received
                state <= IDLE; // Return to IDLE state
            end
        endcase
    end
end

// Step 4: Output Logic
always @(posedge clk) begin
    if (done) begin
        out_bytes <= temp_out_bytes; // Fix: Latch the output bytes when done is asserted
    end
end

endmodule