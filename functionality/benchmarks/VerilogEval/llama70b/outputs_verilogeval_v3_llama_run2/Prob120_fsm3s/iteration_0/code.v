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
always @(posedge clk or posedge reset) begin
    if (reset) begin  // Step 3: Implement the Synchronous Reset
        // If the reset signal is high, reset the state register to the initial state (A)
        state <= A;
    end else begin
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

// Step 4: Implement the Output Logic
// Use a case statement to determine the output signal (out) based on the current state
always @(*) begin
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

endmodule