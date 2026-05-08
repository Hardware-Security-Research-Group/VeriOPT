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
reg [1:0] byte_counter; // Fix: Ensure proper byte counting

// State Transition Logic (Sequential)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Ensure FSM resets to IDLE and counter resets on synchronous reset
        state <= IDLE;
        byte_counter <= 2'b00; // Reset byte counter
        done <= 0; // Ensure done is reset
    end else begin
        // Update state and byte counter
        state <= next_state;
        // Fix: Reset byte counter when returning to IDLE
        if (state == IDLE) begin
            byte_counter <= 2'b00;
        end else if (next_state != IDLE) begin
            byte_counter <= byte_counter + 1;
        end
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
            if (byte_counter == 2'b01) begin // Fix: Ensure transition only after first byte is processed
                next_state = BYTE2;
            end
        end

        BYTE2: begin
            if (byte_counter == 2'b10) begin // Fix: Ensure transition only after second byte is processed
                next_state = BYTE3;
            end
        end

        BYTE3: begin
            if (byte_counter == 2'b11) begin // Fix: Signal done after third byte is processed
                done = 1;
                next_state = IDLE; // Transition back to IDLE for the next message
            end
        end
    endcase
end

endmodule