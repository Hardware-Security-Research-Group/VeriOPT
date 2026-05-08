module TopModule (
    input clk,              // Clock input
    input reset,            // Reset input (active high)
    input [7:0] in,         // 8-bit input data stream
    output reg [23:0] out_bytes, // 24-bit output for message
    output reg done         // Output to signal message completion
);

// State Definitions
// Step 2: Define the states for the FSM
localparam IDLE = 2'b00;
localparam BYTE1 = 2'b01;
localparam BYTE2 = 2'b10;
localparam BYTE3 = 2'b11;

// Registers
// Step 2: Declare registers to hold FSM state, and temporary data
reg [1:0] state;           // Current state of the FSM
reg [7:0] data_reg;        // Temporary register to hold incoming bytes
reg done_reg;              // Register to hold the done signal

// Step 3: State Transition Logic
// Implement state transitions based on the FSM
always @(posedge clk) begin
    if (reset) begin
        // Reset condition: Set to initial state and clear outputs
        state <= IDLE;
        out_bytes <= 24'b0;
        done_reg <= 0;
    end else begin
        case (state)
            IDLE: begin
                // IDLE State: Wait for the start of a message (in[3]=1)
                if (in[3]) begin
                    state <= BYTE1; // Transition to BYTE1 state
                    data_reg <= in;  // Store the first byte in data_reg
                end
            end
            BYTE1: begin
                // BYTE1 State: Second byte of message
                state <= BYTE2;      // Transition to BYTE2 state
                out_bytes[23:16] <= data_reg; // Store first byte in out_bytes
                data_reg <= in;      // Store the second byte in data_reg
            end
            BYTE2: begin
                // BYTE2 State: Third byte of message
                state <= BYTE3;      // Transition to BYTE3 state
                out_bytes[15:8] <= data_reg; // Store second byte in out_bytes
                data_reg <= in;      // Store the third byte in data_reg
            end
            BYTE3: begin
                // BYTE3 State: Message complete
                out_bytes[7:0] <= data_reg; // Store third byte in out_bytes
                done_reg <= 1;      // Set done signal to 1
                state <= IDLE;       // Return to IDLE state
            end
        endcase
    end
end

// Step 4: Output Logic
// Assign done signal based on done_reg
always @(posedge clk) begin
    done <= done_reg; // Output done signal
end

endmodule