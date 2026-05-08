module TopModule (
    input wire clk,       // Clock signal
    input wire reset,     // Synchronous reset signal (active high)
    input wire [7:0] in,  // 8-bit input
    output reg done       // Output signal indicating the end of the message
);

    // Step 2: State Declaration
    // Define parameters for FSM states
    parameter IDLE   = 2'b00;
    parameter BYTE_1 = 2'b01;
    parameter BYTE_2 = 2'b10;
    parameter BYTE_3 = 2'b11;

    // Step 3: State Register
    // Declare a register to hold the current state of the FSM
    reg [1:0] state;

    // Step 4: State Transition Logic
    // Always block for synchronous state transitions
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset to IDLE state
            state <= IDLE;
        end else begin
            case (state)
                IDLE: begin
                    // Step 4: IDLE State
                    // Wait for the first byte with in[3] = 1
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
                    // Transition from BYTE_3 back to IDLE and signal done
                    state <= IDLE;
                end

                default: begin
                    // Default case to handle unexpected scenarios
                    state <= IDLE;
                end
            endcase
        end
    end

    // Step 5: Output Logic
    // Always block for generating the done signal
    always @(posedge clk) begin
        if (reset) begin
            // Reset the done signal
            done <= 0;
        end else begin
            // Set done to 1 in the BYTE_3 state
            if (state == BYTE_3) begin
                done <= 1;
            end else begin
                done <= 0;
            end
        end
    end

endmodule