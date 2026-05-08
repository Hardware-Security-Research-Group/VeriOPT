module TopModule (
    input clk,              // Clock input
    input reset,            // Reset input (active high)
    input [7:0] in,         // 8-bit input data stream
    output reg [23:0] out_bytes, // 24-bit output for message
    output reg done         // Output to signal message completion
);

// State Definitions
localparam IDLE = 2'b00;
localparam BYTE1 = 2'b01;
localparam BYTE2 = 2'b10;
localparam BYTE3 = 2'b11;
localparam DONE = 2'b100;  // Separate state for asserting done

// Registers
reg [2:0] state;           // Current state of the FSM (3 bits to accommodate DONE state)
reg [7:0] byte1, byte2, byte3; // Registers to store each byte
reg done_reg;              // Register to hold the done signal

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset condition - Initialize all registers
        state <= IDLE;
        out_bytes <= 24'b0;
        done_reg <= 0;
        byte1 <= 8'b0;
        byte2 <= 8'b0;
        byte3 <= 8'b0;
    end else begin
        case (state)
            IDLE: begin
                done_reg <= 0; // Ensure done is reset in IDLE
                if (in[3]) begin
                    state <= BYTE1; // Transition to BYTE1 state
                    byte1 <= in; // Capture first byte
                end
            end
            BYTE1: begin
                state <= BYTE2; // Transition to BYTE2 state
                byte2 <= in; // Capture second byte
            end
            BYTE2: begin
                state <= BYTE3; // Transition to BYTE3 state
                byte3 <= in; // Capture third byte
            end
            BYTE3: begin
                // Complete message
                out_bytes <= {byte1, byte2, byte3}; // Concatenate bytes
                done_reg <= 1; // Assert done
                state <= DONE; // Move to DONE state
            end
            DONE: begin
                done_reg <= 0; // Reset done after one cycle
                state <= IDLE; // Return to IDLE state
            end
        endcase
    end
end

// Output Logic
always @(posedge clk) begin
    done <= done_reg; // Output done signal
end

endmodule