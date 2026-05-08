module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Declare Registers and Wires
reg [1:0] state, next_state; // State registers for FSM
wire in_valid; // Wire to check if in[3] is 1

// Parameter declaration for FSM states
parameter IDLE = 2'b00, BYTE1 = 2'b01, BYTE2 = 2'b10, BYTE3 = 2'b11;

// Assign In-Valid Wire
assign in_valid = in[3];

// State Machine Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset condition: Set state to IDLE and clear done
        state <= IDLE;
        done <= 0;
    end else begin
        // Update state to next_state
        state <= next_state;
    end
end

always @(*) begin
    // Default assignments for next_state and done
    next_state = state;
    done = 0; // Ensure done is reset by default
    
    case (state)
        IDLE: begin
            // IDLE State: Check for in_valid to transition to BYTE1
            if (in_valid) next_state = BYTE1;
        end
        BYTE1: begin
            // BYTE1 State: Transition to BYTE2
            next_state = BYTE2;
        end
        BYTE2: begin
            // BYTE2 State: Transition to BYTE3
            next_state = BYTE3;
        end
        BYTE3: begin
            // BYTE3 State: Transition to IDLE and set done
            next_state = IDLE;
            done = 1; // Fix: Assert done when moving from BYTE3 to IDLE
        end
    endcase
end

// Sequential Logic for Output
always @(posedge clk) begin
    if (reset) begin
        // Reset condition: Clear out_bytes
        out_bytes <= 24'b0;
    end else if (state == BYTE3) begin
        // Fix: Capture the third byte and prepare done output
        out_bytes <= {out_bytes[15:0], in};
    end else if (state != IDLE) begin
        // Shift in the new byte into out_bytes
        out_bytes <= {out_bytes[15:0], in};
    end
end

endmodule