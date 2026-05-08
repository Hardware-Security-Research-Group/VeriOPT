module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameters representing states
parameter A = 1'b0;
parameter B = 1'b1;

// Registers to hold the current state, count of 'w', and cycle count
reg state;
reg [1:0] w_count;       // 2-bit register to count 'w = 1'
reg [1:0] cycle_count;   // 2-bit register to track three clock cycles in state B

// Step 1: Declare the Module and Ports
// Module is already declared with input and output ports

// Step 2: Declare Registers for FSM
// Registers are declared above

// Step 3 & 4: Implement the FSM Logic with Synchronous Reset
always @(posedge clk) begin
    if (reset) begin
        // On reset, set state to A, w_count and cycle_count to 0, and z to 0
        state <= A;
        w_count <= 2'd0;
        cycle_count <= 2'd0;
        z <= 1'b0;
    end else begin
        case (state)
            A: begin
                // State A: Wait for s = 1 to transition to state B
                if (s) begin
                    state <= B;
                    w_count <= 2'd0;  // Reset w_count for new sequence
                    cycle_count <= 2'd0; // Reset cycle_count for new sequence
                end
            end
            
            B: begin
                // State B: Check w for three cycles
                if (cycle_count < 2'd3) begin
                    cycle_count <= cycle_count + 1'd1;
                    if (w) begin
                        w_count <= w_count + 1'd1;
                    end
                end else begin
                    // After three cycles, determine value of z
                    if (w_count == 2'd2) begin
                        z <= 1'b1;
                    end else begin
                        z <= 1'b0;
                    end
                    // Prepare for next sequence
                    w_count <= 2'd0;
                    cycle_count <= 2'd0;
                end
            end
        endcase
    end
end

endmodule