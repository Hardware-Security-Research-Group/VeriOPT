module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Define states for the FSM
localparam WAIT_FOR_START = 2'd0;
localparam BYTE_1 = 2'd1;
localparam BYTE_2 = 2'd2;
localparam BYTE_3 = 2'd3;

// State register to hold the current state of the FSM
reg [1:0] state;

// Register to hold the 24-bit buffer for storing 3 bytes of the message
reg [23:0] buffer;

// Always block to handle state transitions and output logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset condition to initialize state, done, buffer, and out_bytes
        state <= WAIT_FOR_START; // Set the initial state
        done <= 0;               // Reset done signal
        buffer <= 24'd0;         // Clear the buffer
        out_bytes <= 24'd0;      // Clear the output bytes
    end else begin
        done <= 0; // Ensure done is low by default
        case (state)
            WAIT_FOR_START: begin
                // Fix: Wait for the first byte with in[3] = 1
                if (in[3] == 1) begin
                    state <= BYTE_1;  // Transition to BYTE_1 state
                    buffer[23:16] <= in; // Store the first byte
                end
            end
            
            BYTE_1: begin
                // Fix: Handle the second byte
                state <= BYTE_2;       // Transition to BYTE_2 state
                buffer[15:8] <= in;    // Store the second byte
            end
            
            BYTE_2: begin
                // Fix: Handle the third byte
                state <= BYTE_3;       // Transition to BYTE_3 state
                buffer[7:0] <= in;     // Store the third byte
            end
            
            BYTE_3: begin
                // Fix: Correctly assert done for one cycle and set out_bytes
                done <= 1;             // Set done to indicate message complete
                out_bytes <= buffer;   // Output the complete message
                state <= WAIT_FOR_START; // Transition back to WAIT_FOR_START
            end
            
            default: begin
                state <= WAIT_FOR_START; // Default case to handle undefined state
            end
        endcase
    end
end

endmodule