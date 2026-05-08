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

// Step 3: Implement the state transition logic and output logic
// Fix: Changed the reset sensitivity from posedge to negedge to implement asynchronous reset
always @(posedge clk or negedge reset) begin
    // Step 6: Implement the reset logic
    if (!reset) begin
        // Reset the state register to state A (2'b00) on the negative edge of the reset signal
        state_reg <= A;
        // Fix: Set output to 0 on reset
        out <= 1'b0;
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
                // Fix: Set output to 0 for state A
                out <= 1'b0;
            end
            B: begin
                // State B: next state is C if in = 0, next state is B if in = 1
                if (!in) begin
                    state_reg <= C;
                end else begin
                    state_reg <= B;
                end
                // Fix: Set output to 0 for state B
                out <= 1'b0;
            end
            C: begin
                // State C: next state is A if in = 0, next state is D if in = 1
                if (!in) begin
                    state_reg <= A;
                end else begin
                    state_reg <= D;
                end
                // Fix: Set output to 0 for state C
                out <= 1'b0;
            end
            D: begin
                // State D: next state is C if in = 0, next state is B if in = 1
                if (!in) begin
                    state_reg <= C;
                end else begin
                    state_reg <= B;
                end
                // Fix: Set output to 1 for state D
                out <= 1'b1;
            end
        endcase
    end
end

endmodule