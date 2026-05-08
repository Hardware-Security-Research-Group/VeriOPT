module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Define FSM states
parameter IDLE  = 2'b00;
parameter BYTE1 = 2'b01;
parameter BYTE2 = 2'b10;
parameter BYTE3 = 2'b11;

// Declare internal registers
reg [1:0] state, next_state;   // Current and next state
reg [23:0] data_buffer;        // Buffer to store the 3 bytes
reg done_reg;                  // Register to indicate done signal

// Step 1: Module Declaration
// Module declaration is completed above

// Step 2: State Machine Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 2a: Reset Condition
        state <= IDLE;                // Initialize state to IDLE
        data_buffer <= 24'd0;         // Clear data buffer
        done_reg <= 0;                // Clear done signal
    end else begin
        // Update the current state
        state <= next_state;
    end
end

// Step 3: Byte Capture and Message Assembly
always @(posedge clk) begin
    if (!reset) begin
        case (state)
            IDLE: begin
                if (in[3] == 1) begin
                    // Capture the first byte
                    data_buffer[23:16] <= in;
                end
            end

            BYTE1: begin
                // Capture the second byte
                data_buffer[15:8] <= in;
            end

            BYTE2: begin
                // Capture the third byte
                data_buffer[7:0] <= in;
            end
        endcase
    end
end

// Step 4: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        done <= 0;                    // Reset done signal
    end else begin
        done <= done_reg;             // Update done output
    end
end

// Step 2b: State Transitions
always @(*) begin
    // Default next state
    next_state = state;
    done_reg = 0;

    case (state)
        IDLE: begin
            if (in[3] == 1) begin
                next_state = BYTE1;   // Transition to BYTE1
            end
        end

        BYTE1: begin
            next_state = BYTE2;       // Transition to BYTE2
        end

        BYTE2: begin
            next_state = BYTE3;       // Transition to BYTE3
        end

        BYTE3: begin
            done_reg = 1;             // Signal done
            next_state = IDLE;        // Transition to IDLE
        end
    endcase
end

// Step 5: Signal Assignments and Outputs
assign out_bytes = data_buffer;       // Assign data buffer to out_bytes

endmodule