module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Step 2: Define FSM states using parameters
parameter A = 1'b0; // Reset state
parameter B = 1'b1; // State to examine 'w' over three clock cycles

// Step 3: Declare registers for state, w_count, and cycle_count
reg state;
reg [1:0] w_count;
reg [1:0] cycle_count;

// Step 4: Implement state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Step 4.a: Reset logic to go to state A and set z to 0
        state <= A;
        z <= 1'b0;
        w_count <= 2'b00;
        cycle_count <= 2'b00;
    end else begin
        case (state)
            A: begin
                // Step 4.b: Remain in state A if s is 0, transition to B if s is 1
                if (s == 1'b1) begin
                    state <= B;
                    w_count <= 2'b00;
                    cycle_count <= 2'b00;
                end
                z <= 1'b0; // Ensure z remains 0 in state A
            end
            B: begin
                // Step 4.c: Examine w over three clock cycles
                if (cycle_count < 2'b11) begin
                    cycle_count <= cycle_count + 1'b1;
                    if (w == 1'b1) begin
                        w_count <= w_count + 1'b1;
                    end
                end else begin
                    // Step 4.d: After three cycles, set z based on w_count
                    if (w_count == 2'b10) begin
                        z <= 1'b1;
                    end else begin
                        z <= 1'b0;
                    end
                    // Reset counters and continue examining w
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end
            end
        endcase
    end
end

endmodule