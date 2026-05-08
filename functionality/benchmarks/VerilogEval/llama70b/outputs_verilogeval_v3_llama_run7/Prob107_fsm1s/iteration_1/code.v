// Step 1: Define the module and its interface
module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 2: Define the states and their corresponding outputs
reg [0:0] state; // 0 for state B, 1 for state A
parameter B = 1'b0; // state B
parameter A = 1'b1; // state A

// Step 3: Define the state transitions
always @(posedge clk) begin
    // Fix 1: Check reset only on the positive edge of the clock
    if (reset) begin
        // Step 4: Implement the reset logic
        state <= B; // reset state is B
        out <= 1'b1; // output out = 1 for state B
    end else begin
        case (state)
            B: begin
                if (!in) begin
                    // State B to state A when in = 0
                    state <= A;
                    out <= 1'b0; // output out = 0 for state A
                end else begin
                    // State B to state B when in = 1
                    state <= B;
                    out <= 1'b1; // output out = 1 for state B
                end
            end
            A: begin
                if (!in) begin
                    // State A to state B when in = 0
                    state <= B;
                    out <= 1'b1; // output out = 1 for state B
                end else begin
                    // State A to state A when in = 1
                    state <= A;
                    out <= 1'b0; // output out = 0 for state A
                end
            end
        endcase
    end
end

endmodule