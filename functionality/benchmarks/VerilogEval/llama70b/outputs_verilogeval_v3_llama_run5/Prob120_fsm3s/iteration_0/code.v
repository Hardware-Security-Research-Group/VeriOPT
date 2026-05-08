module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 1: Define the states and their corresponding binary values
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Declare the state register and its initial value
reg [1:0] state_reg;

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 6: Implement the reset logic
    if (reset) begin
        // Reset the state register to state A (2'b00) on the positive edge of the reset signal
        state_reg <= A;
    end else begin
        // Step 4: Determine the next state based on the current state and input in
        case (state_reg)
            A: begin
                // State A: next state is A if in = 0, next state is B if in = 1
                if (!in) begin
                    state_reg <= A;
                end else begin
                    state_reg <= B;
                end
            end
            B: begin
                // State B: next state is C if in = 0, next state is B if in = 1
                if (!in) begin
                    state_reg <= C;
                end else begin
                    state_reg <= B;
                end
            end
            C: begin
                // State C: next state is A if in = 0, next state is D if in = 1
                if (!in) begin
                    state_reg <= A;
                end else begin
                    state_reg <= D;
                end
            end
            D: begin
                // State D: next state is C if in = 0, next state is B if in = 1
                if (!in) begin
                    state_reg <= C;
                end else begin
                    state_reg <= B;
                end
            end
        endcase
    end
end

// Step 5: Implement the output logic
always @(*) begin
    // Determine the output value based on the current state
    case (state_reg)
        A, B, C: begin
            // Output is 0 for states A, B, and C
            out = 1'b0;
        end
        D: begin
            // Output is 1 for state D
            out = 1'b1;
        end
    endcase
end

endmodule