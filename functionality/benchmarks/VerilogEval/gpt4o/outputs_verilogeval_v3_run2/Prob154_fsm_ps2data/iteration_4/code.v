module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

    // Step 2: Define State Machine States
    typedef enum reg [1:0] {
        IDLE  = 2'b00,
        BYTE1 = 2'b01,
        BYTE2 = 2'b10,
        BYTE3 = 2'b11
    } state_t;
    
    // Step 3: Declare Registers
    reg [1:0] state;  // Register for state tracking
    reg [7:0] byte1, byte2, byte3;  // Registers for message storage

    // Step 4: Implement the FSM Logic
    always @(posedge clk) begin
        // Step 5: Reset Logic
        if (reset) begin
            state    <= IDLE;   // Initialize state to IDLE
            done     <= 0;      // Clear done signal
            byte1    <= 8'd0;   // Reset byte1 storage
            byte2    <= 8'd0;   // Reset byte2 storage
            byte3    <= 8'd0;   // Reset byte3 storage
            out_bytes <= 24'd0; // Reset output bytes
        end else begin
            case (state)
                // Step 6: State Transitions and Byte Storage
                IDLE: begin
                    done <= 0;  // Clear done signal in IDLE state
                    if (in[3] == 1) begin
                        state <= BYTE1;  // Transition to BYTE1 on in[3] = 1
                        byte1 <= in;     // Store first byte
                    end
                end

                BYTE1: begin
                    state <= BYTE2;  // Transition to BYTE2
                    byte2 <= in;     // Store second byte
                end

                BYTE2: begin
                    state <= BYTE3;  // Transition to BYTE3
                    byte3 <= in;     // Store third byte
                end

                BYTE3: begin
                    state <= IDLE;  // Transition back to IDLE
                    done <= 1;      // Step 8: Assert done signal for one cycle
                    out_bytes <= {byte1, byte2, byte3};  // Step 7: Update out_bytes with concatenated message
                end
            endcase
        end
    end

endmodule