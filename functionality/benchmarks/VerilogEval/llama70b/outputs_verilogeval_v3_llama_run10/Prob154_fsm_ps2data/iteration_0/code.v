`timescale 1ns/1ns

// Step 1: Define the module interface
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states
reg [1:0] state; // 2-bit state register
parameter IDLE = 2'd0, BYTE1 = 2'd1, BYTE2 = 2'd2, BYTE3 = 2'd3;

// Step 3: Implement the FSM logic
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        state <= IDLE; // Reset state to IDLE
        out_bytes <= 24'd0; // Reset out_bytes to 0
        done <= 1'b0; // Reset done to 0
    end else begin
        case (state)
            IDLE: begin
                // Check if in[3] is 1, if so, transition to BYTE1
                if (in[3] == 1'b1) begin
                    state <= BYTE1; // Transition to BYTE1
                    out_bytes[23:16] <= in; // Store in in out_bytes[23:16]
                end else begin
                    state <= IDLE; // Stay in IDLE
                end
            end
            BYTE1: begin
                state <= BYTE2; // Transition to BYTE2
                out_bytes[15:8] <= in; // Store in in out_bytes[15:8]
            end
            BYTE2: begin
                state <= BYTE3; // Transition to BYTE3
                out_bytes[7:0] <= in; // Store in in out_bytes[7:0]
            end
            BYTE3: begin
                state <= IDLE; // Transition back to IDLE
                done <= 1'b1; // Signal done
            end
        endcase
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == BYTE3) begin
        done <= 1'b1; // Signal done
    end else begin
        done <= 1'b0; // Reset done to 0
    end
end

endmodule