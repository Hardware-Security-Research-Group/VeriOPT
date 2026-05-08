module TopModule (
    input clk,            // Clock signal
    input reset,          // Synchronous reset (active high)
    input [7:0] in,       // 8-bit input data stream
    output reg done       // Output signal indicating message receipt
);

    // Step 2: Define state parameters for FSM
    parameter IDLE = 2'b00;
    parameter BYTE1 = 2'b01;
    parameter BYTE2 = 2'b10;
    parameter BYTE3 = 2'b11;

    // Step 3: Set up registers to hold the current state and next state
    reg [1:0] state, next_state;

    // Step 4: Implement state transition logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // 4a: In reset condition, set the state to IDLE
            state <= IDLE;
        end else begin
            // 4b: Update the state to next_state
            state <= next_state;
        end
    end

    // Step 5: Implement next state logic
    always @(*) begin
        case (state)
            IDLE: begin
                // 5a: In IDLE state, check if in[3] is 1
                if (in[3] == 1) begin
                    next_state = BYTE1; // Transition to BYTE1
                end else begin
                    next_state = IDLE; // Remain in IDLE
                end
            end
            BYTE1: begin
                // 5b: Transition to BYTE2 unconditionally
                next_state = BYTE2;
            end
            BYTE2: begin
                // 5c: Transition to BYTE3 unconditionally
                next_state = BYTE3;
            end
            BYTE3: begin
                // 5d: Transition back to IDLE
                next_state = IDLE;
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // Step 6: Implement output logic for done
    always @(posedge clk) begin
        if (reset) begin
            done <= 0; // 6a: Reset condition, done is 0
        end else if (state == BYTE3) begin
            done <= 1; // 6a: Assert done in BYTE3 state
        end else begin
            done <= 0; // 6b: Deassert done otherwise
        end
    end

endmodule