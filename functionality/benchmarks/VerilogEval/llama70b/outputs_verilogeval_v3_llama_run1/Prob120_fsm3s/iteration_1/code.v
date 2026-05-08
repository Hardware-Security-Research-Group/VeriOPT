module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 1: Define the states and their encoding
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 2: Declare the current state register
reg [1:0] current_state; // Current state register

// Step 3: Implement the state transition logic and output logic
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        // Reset the current state to A
        current_state <= A;
        // Fix 1: Reset output to 0 when reset is asserted
        out <= 1'b0; 
    end else begin
        // Step 3: Implement the state transition logic
        case (current_state)
            A: begin
                // Next state is A if in = 0, B if in = 1
                if (!in) begin
                    current_state <= A;
                end else begin
                    current_state <= B;
                end
            end
            B: begin
                // Next state is C if in = 0, B if in = 1
                if (!in) begin
                    current_state <= C;
                end else begin
                    current_state <= B;
                end
            end
            C: begin
                // Next state is A if in = 0, D if in = 1
                if (!in) begin
                    current_state <= A;
                end else begin
                    current_state <= D;
                end
            end
            D: begin
                // Next state is C if in = 0, B if in = 1
                if (!in) begin
                    current_state <= C;
                end else begin
                    current_state <= B;
                end
            end
        endcase
        // Step 4: Implement the output logic
        // Fix 2: Update output logic inside the always block
        case (current_state)
            A, B, C: out <= 1'b0;
            D: out <= 1'b1;
        endcase
    end
end

endmodule