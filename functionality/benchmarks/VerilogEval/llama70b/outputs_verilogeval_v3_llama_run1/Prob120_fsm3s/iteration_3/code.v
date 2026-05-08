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
always @(posedge clk or negedge reset) begin
    // Step 5: Implement the reset logic
    if (!reset) begin
        // Fix 1: Reset the current state to A when reset is low
        // This ensures that the module is properly reset to the initial state
        current_state <= A;
        // Fix 2: Reset output to 0 when reset is low
        // This ensures that the output is reset to 0 when the reset signal is low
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
        case (current_state)
            A, B, C: out <= 1'b0;
            D: out <= 1'b1;
        endcase
    end
end

// Fix 3: Initialize the current state and output variables
// This ensures that the module is properly initialized when it is first instantiated
initial begin
    current_state = A;
    out = 1'b0;
end

endmodule