`timescale 1ns/1ns

// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    // Fix: Change output direction to reg
    output reg [23:0] out_bytes,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

// Step 3: Implement the FSM logic
reg [1:0] state;
reg [1:0] next_state;
reg [23:0] out_bytes_reg;
reg done_reg;

// Step 4: Implement the reset logic
// Reset the FSM to the IDLE state and reset the out_bytes output to a don't-care value
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        out_bytes_reg <= 24'd0;
        done_reg <= 1'b0;
    end else begin
        // Implement the FSM logic
        case (state)
            IDLE: begin
                // If in[3]=1, transition to BYTE1 state
                if (in[3] == 1'b1) begin
                    next_state <= BYTE1;
                    // Store the current byte in out_bytes[23:16]
                    out_bytes_reg <= {in, 16'd0};
                end else begin
                    next_state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition to BYTE2 state
                next_state <= BYTE2;
                // Store the current byte in out_bytes[15:8]
                out_bytes_reg <= {out_bytes_reg[23:8], in};
            end
            BYTE2: begin
                // Transition to BYTE3 state
                next_state <= BYTE3;
                // Store the current byte in out_bytes[7:0]
                out_bytes_reg <= {out_bytes_reg[23:8], in};
            end
            BYTE3: begin
                // Assert done signal when the FSM is in the BYTE3 state
                done_reg <= 1'b1;
                // Transition to IDLE state
                next_state <= IDLE;
            end
        endcase
        state <= next_state;
        // Fix: Reset done signal when transitioning from BYTE3 to IDLE
        if (state == BYTE3 && next_state == IDLE) begin
            done_reg <= 1'b0; // Reset done signal
        end
    end
end

// Fix: Update out_bytes signal
// Update out_bytes signal only when done signal is asserted
always @(posedge clk) begin
    if (done_reg) begin
        // Fix: Update out_bytes signal with the value of out_bytes_reg
        out_bytes <= out_bytes_reg;
        // Fix: Reset done signal after updating out_bytes signal
        done <= 1'b1;
    end else begin
        // Fix: Reset out_bytes signal when done signal is not asserted
        out_bytes <= 24'd0;
        // Fix: Reset done signal when it is not asserted
        done <= 1'b0;
    end
end

// Fix: Initialize out_bytes and done to avoid undefined values
initial begin
    out_bytes = 24'd0;
    done = 1'b0;
end

endmodule