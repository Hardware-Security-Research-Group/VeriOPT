module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Parameter Definitions for State Encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Registers to hold current and next state
reg [1:0] state, next_state;

// State Flip-Flops
// Implementation Step 3: State transition on positive edge of clk and synchronous reset
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        state <= A; // Reset to initial state A
    end else begin
        state <= next_state; // Update state to next state
    end
end

// Next State Logic
// Implementation Step 4: Determine the next state based on current state and inputs (r)
always @(*) begin
    case (state)
        A: begin
            if (r[0]) begin
                next_state = B; // Transition to B if r[0] is 1
            end else if (r[1]) begin
                next_state = C; // Transition to C if r[0] is 0 and r[1] is 1
            end else if (r[2]) begin
                next_state = D; // Transition to D if r[0] = 0, r[1] = 0, and r[2] is 1
            end else begin
                next_state = A; // Remain in A if no requests
            end
        end
        B: begin
            if (r[0]) begin
                next_state = B; // Remain in B if r[0] is 1
            end else begin
                next_state = A; // Transition to A if r[0] is 0
            end
        end
        C: begin
            if (r[1]) begin
                next_state = C; // Remain in C if r[1] is 1
            end else begin
                next_state = A; // Transition to A if r[1] is 0
            end
        end
        D: begin
            next_state = A; // Always transition back to A from D
        end
        default: next_state = A; // Default to A for safety
    endcase
end

// Output Logic
// Implementation Step 5: Set output g based on current state
always @(*) begin
    case (state)
        B: begin
            g = 3'b001; // Grant to device 0
        end
        C: begin
            g = 3'b010; // Grant to device 1
        end
        D: begin
            g = 3'b100; // Grant to device 2
        end
        default: begin
            g = 3'b000; // No grants
        end
    endcase
end

endmodule