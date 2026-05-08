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
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        state <= B; // reset state is B
    end else begin
        case (state)
            B: begin
                if (!in) begin
                    // State B to state A when in = 0
                    state <= A;
                end else begin
                    // State B to state B when in = 1
                    state <= B;
                end
            end
            A: begin
                if (!in) begin
                    // State A to state B when in = 0
                    state <= B;
                end else begin
                    // State A to state A when in = 1
                    state <= A;
                end
            end
        endcase
    end
end

// Step 5: Assign the output based on the current state
always @(*) begin
    case (state)
        B: begin
            // Output out = 1 for state B
            out = 1'b1;
        end
        A: begin
            // Output out = 0 for state A
            out = 1'b0;
        end
    endcase
end

// Step 6: No additional code is required as the output is already assigned

endmodule