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

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset to IDLE state
            state <= IDLE;
            done <= 0;  // Reset the done signal
        end else begin
            case (state)
                IDLE: begin
                    // Fix: Ensure we only transition to BYTE_1 when in[3] = 1
                    if (in[3] == 1) begin
                        state <= BYTE_1;
                    end
                end

                BYTE_1: begin
                    // Transition from BYTE_1 to BYTE_2
                    state <= BYTE_2;
                end

                BYTE_2: begin
                    // Transition from BYTE_2 to BYTE_3
                    state <= BYTE_3;
                end

                BYTE_3: begin
                    // Fix: Transition back to IDLE and assert done in the next cycle
                    state <= IDLE;
                end

                default: begin
                    // Default case to handle unexpected scenarios
                    state <= IDLE;
                end
            endcase
        end
    end

    // Output Logic
    always @(posedge clk) begin
        if (reset) begin
            done <= 0;  // Reset the done signal on reset
        end else if (state == BYTE_3) begin
            // Fix: Assert done signal when transitioning from BYTE_3 to IDLE
            done <= 1;
        end else begin
            done <= 0;  // Otherwise, keep done signal low
        end
    end

endmodule