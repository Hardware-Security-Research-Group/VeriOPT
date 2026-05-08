module TopModule (
    input clk,            // Clock signal
    input reset,          // Synchronous reset (active high)
    input [7:0] in,       // 8-bit input data stream
    output reg done       // Output signal indicating message receipt
);

    // Define state parameters for FSM
    parameter IDLE = 2'b00;
    parameter BYTE1 = 2'b01;
    parameter BYTE2 = 2'b10;
    parameter BYTE3 = 2'b11;

    // Set up registers to hold the current state and next state
    reg [1:0] state, next_state;

    // Implement state transition logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;  // Reset condition, set the state to IDLE
        end else begin
            state <= next_state;  // Update the state to next_state
        end
    end

    // Implement next state logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (in[3] == 1) begin
                    next_state = BYTE1; // Transition to BYTE1
                end else begin
                    next_state = IDLE; // Remain in IDLE
                end
            end
            BYTE1: begin
                next_state = BYTE2; // Transition to BYTE2 unconditionally
            end
            BYTE2: begin
                next_state = BYTE3; // Transition to BYTE3 unconditionally
            end
            BYTE3: begin
                if (in[3] == 1) begin
                    next_state = BYTE1; // Fix: Transition to BYTE1 if next message starts
                end else begin
                    next_state = IDLE; // Otherwise, go back to IDLE
                end
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // Implement output logic for done
    always @(posedge clk) begin
        if (reset) begin
            done <= 0; // Reset condition, done is 0
        end else if (state == BYTE3) begin
            done <= 1; // Assert done during BYTE3
        end else begin
            done <= 0; // Deassert done otherwise
        end
    end

endmodule