module TopModule(
    input clk,
    input reset,
    input [7:0] in,          // 8-bit input
    output reg [23:0] out_bytes, // 24-bit output for the message
    output reg done          // Done signal
);

// State definitions for the FSM
typedef enum reg [1:0] {
    IDLE = 2'b00,   // Waiting for the start of a message
    BYTE1 = 2'b01,  // Received first byte of the message
    BYTE2 = 2'b10,  // Received second byte of the message
    BYTE3 = 2'b11   // Received third byte of the message
} state_t;

reg state_t state;  // Register to hold the current state
reg [23:0] message; // Register to store the 3 bytes of the message
reg done_next;      // Next state logic for done

// State machine for processing the input bytes
always @(posedge clk) begin
    if (reset) begin
        // Reset Logic
        state <= IDLE;         // Initialize state to IDLE
        message <= 24'b0;      // Clear the message register
        done <= 0;             // Clear the done signal
        done_next <= 0;        // Clear the next cycle done logic
    end else begin
        case (state)
            IDLE: begin
                if (in[3] == 1) begin
                    state <= BYTE1;           // Transition to BYTE1
                    message[23:16] <= in;     // Capture the first byte
                    done_next <= 0;           // Ensure the next cycle done logic is clear
                end else begin
                    done_next <= 0;           // Ensure the next cycle done logic is clear
                end
            end
            BYTE1: begin
                state <= BYTE2;               // Transition to BYTE2
                message[15:8] <= in;          // Capture the second byte
                done_next <= 0;               // Ensure the next cycle done logic is clear
            end
            BYTE2: begin
                state <= BYTE3;               // Transition to BYTE3
                message[7:0] <= in;           // Capture the third byte
                done_next <= 0;               // Ensure the next cycle done logic is clear
            end
            BYTE3: begin
                done_next <= 1;               // Set done signal logic for next cycle
                out_bytes <= message;         // Assign message to out_bytes
                state <= IDLE;                // Transition back to IDLE
            end
        endcase
        done <= done_next;                    // Latch done signal
    end
end

endmodule