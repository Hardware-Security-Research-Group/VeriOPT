module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 1: Define the States and Outputs
// Define an enumeration of the states (A, B, C, D) and assign them unique binary values
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Define the output signal (out) based on the current state
reg [1:0] state;  // current state register

// Step 2: Implement the State Transition Logic
// Create a case statement to handle the next state logic for each current state (A, B, C, D)
// Fix 1: Changed the reset sensitivity to negedge to match the active-high reset signal
always @(posedge clk or negedge reset) begin
    // Fix 2: Added comments to explain the reset logic
    if (!reset) begin  // Reset logic
        // If the reset signal is high, reset the state register to the initial state (A)
        state <= A;
    end else begin
        // State transition logic
        case (state)
            A: begin
                // State A: next state = A if in = 0, next state = B if in = 1
                if (!in) begin
                    state <= A;
                end else begin
                    state <= B;
                end
            end
            B: begin
                // State B: next state = C if in = 0, next state = B if in = 1
                if (!in) begin
                    state <= C;
                end else begin
                    state <= B;
                end
            end
            C: begin
                // State C: next state = A if in = 0, next state = D if in = 1
                if (!in) begin
                    state <= A;
                end else begin
                    state <= D;
                end
            end
            D: begin
                // State D: next state = C if in = 0, next state = B if in = 1
                if (!in) begin
                    state <= C;
                end else begin
                    state <= B;
                end
            end
        endcase
    end
end

// Step 3: Implement the Output Logic
// Use a case statement to determine the output signal (out) based on the current state
// Fix 3: Changed the output logic to use a separate always block
// Fix 4: Added a reset clause to the output logic to reset the output out when the reset signal is asserted
always @(posedge clk) begin
    if (!reset) begin
        // Reset the output out to 0 when the reset signal is asserted
        out <= 0;
    end else begin
        // Output logic
        case (state)
            A, B, C: begin
                // Output signal (out) = 0 for states A, B, C
                out <= 0;
            end
            D: begin
                // Output signal (out) = 1 for state D
                out <= 1;
            end
        endcase
    end
end

endmodule