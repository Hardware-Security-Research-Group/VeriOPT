module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

    // Step 2: State Declaration
    // Define FSM states using parameters
    typedef enum reg [1:0] {
        IDLE  = 2'b00, // Initial state, waiting for the start of a message
        BYTE1 = 2'b01, // First byte of the message received
        BYTE2 = 2'b10, // Second byte of the message received
        BYTE3 = 2'b11  // Third byte of the message received
    } state_t;

    state_t state, next_state;

    // Buffer to store the 3-byte message
    reg [23:0] buffer;

    // Step 3: FSM Logic and Step 4: Buffer Management
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset logic
            state <= IDLE;     // Reset to IDLE state
            done <= 0;         // Reset done signal
            buffer <= 24'd0;   // Clear the buffer
        end else begin
            state <= next_state; // Transition to the next state
            // Store bytes in buffer based on the current state
            case (state)
                BYTE1: buffer[23:16] <= in; // Store first byte
                BYTE2: buffer[15:8]  <= in; // Store second byte
                BYTE3: buffer[7:0]   <= in; // Store third byte
            endcase
        end
    end

    // Next state logic and output control
    always @(*) begin
        // Default values for outputs
        next_state = state;
        done = 0;

        case (state)
            IDLE: begin
                if (in[3]) next_state = BYTE1; // Detect start of message
            end
            BYTE1: begin
                next_state = BYTE2; // Transition to BYTE2
            end
            BYTE2: begin
                next_state = BYTE3; // Transition to BYTE3
            end
            BYTE3: begin
                next_state = IDLE;  // Return to IDLE after the third byte
                done = 1;           // Set done to indicate message received
            end
        endcase
    end

    // Step 5: Output Logic
    always @(posedge clk) begin
        if (done) begin
            out_bytes <= buffer; // Output the complete message when done is asserted
        end else begin
            out_bytes <= 24'd0; // Clear out_bytes when not done
        end
    end

endmodule