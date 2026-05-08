module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Synchronous reset signal (active high)
    input wire [7:0] in,  // 8-bit input
    output reg done       // Output signal indicating the end of the message
);

    // State Declaration
    parameter IDLE   = 2'b00;
    parameter BYTE_1 = 2'b01;
    parameter BYTE_2 = 2'b10;
    parameter BYTE_3 = 2'b11;

    // State Register
    reg [1:0] state;
    reg [1:0] next_state; // Fix: Using next_state for better timing control

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // Reset state
            done <= 0;     // Reset done signal
        end else begin
            state <= next_state; // Update state
        end
    end

    // Next State Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (in[3] == 1) begin
                    next_state = BYTE_1; // Transition to BYTE_1 if in[3] = 1
                end else begin
                    next_state = IDLE;
                end
            end

            BYTE_1: begin
                next_state = BYTE_2; // Transition from BYTE_1 to BYTE_2
            end

            BYTE_2: begin
                next_state = BYTE_3; // Transition from BYTE_2 to BYTE_3
            end

            BYTE_3: begin
                next_state = IDLE; // Transition to IDLE after the third byte
            end

            default: begin
                next_state = IDLE; // Default to IDLE
            end
        endcase
    end

    // Output Logic
    always @(posedge clk) begin
        if (reset) begin
            done <= 0;  // Reset the done signal on reset
        end else if (state == BYTE_3) begin
            done <= 1; // Fix: Assert done for one cycle after BYTE_3
        end else begin
            done <= 0; // Otherwise, keep done signal low
        end
    end

endmodule