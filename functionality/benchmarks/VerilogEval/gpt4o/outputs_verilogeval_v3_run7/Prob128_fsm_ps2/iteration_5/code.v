module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// State Definitions
localparam IDLE  = 2'b00;
localparam BYTE1 = 2'b01;
localparam BYTE2 = 2'b10;
localparam BYTE3 = 2'b11;

// Registers for Current and Next State
reg [1:0] state, next_state;

// State Transition Logic (Sequential)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Ensure FSM resets to IDLE on synchronous reset
        state <= IDLE;
        done <= 0; // Ensure done is reset
    end else begin
        // Update state
        state <= next_state;
    end
end

// Next State Logic (Combinational)
always @(*) begin
    // Default next_state and output
    next_state = state;
    done = 0;

    case (state)
        IDLE: begin
            if (in[3] == 1'b1) begin
                // Fix: Transition to BYTE1 when in[3] is 1
                next_state = BYTE1;
            end
        end

        BYTE1: begin
            // Fix: Transition to BYTE2 after receiving the first byte
            next_state = BYTE2;
        end

        BYTE2: begin
            // Fix: Transition to BYTE3 after receiving the second byte
            next_state = BYTE3;
        end

        BYTE3: begin
            // Fix: Signal done after third byte is processed
            done = 1;
            next_state = IDLE; // Transition back to IDLE for the next message
        end
    endcase
end

endmodule