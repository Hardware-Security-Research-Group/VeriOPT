// Step 1: Define the states and their corresponding binary values
// Define the four states A, B, C, and D with their corresponding binary values
// For example, A = 2'b00, B = 2'b01, C = 2'b10, and D = 2'b11
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 2: Declare the module and its ports
// Declare the module TopModule with the specified input and output ports: clk, reset, in, and out
module TopModule(
    input clk, 
    input reset, 
    input in, 
    output reg out
);

// Step 3: Define the state register and its initial value
// Define a 2-bit register to store the current state of the FSM
reg [1:0] state;

// Initialize the state register to state A (2'b00) on reset
// Fix: Changed negedge reset to posedge reset to ensure synchronous reset
// Fix: Made the always block sensitive only to posedge clk
always @(posedge clk) begin
    if (reset) begin
        // Step 6: Implement the synchronous reset logic
        // Use a synchronous active high reset to reset the FSM to state A when the reset signal is high
        state <= A;
    end else begin
        // Step 4: Implement the state transition logic
        // Use a case statement to implement the state transition logic based on the current state and input value
        case (state)
            A: begin
                if (!in) begin
                    state <= A;
                end else begin
                    state <= B;
                end
            end
            B: begin
                if (!in) begin
                    state <= C;
                end else begin
                    state <= B;
                end
            end
            C: begin
                if (!in) begin
                    state <= A;
                end else begin
                    state <= D;
                end
            end
            D: begin
                if (!in) begin
                    state <= C;
                end else begin
                    state <= B;
                end
            end
            default: state <= A; // Fix: Added default case to handle unexpected values
        endcase
    end
end

// Step 5: Implement the output logic
// Determine the output value based on the current state
// Fix: No changes needed, but added comment for clarity
always @(*) begin
    case (state)
        A, B, C: out <= 1'b0; // Output is 0 for states A, B, and C
        D: out <= 1'b1; // Output is 1 for state D
        default: out <= 1'b0; // Fix: Added default case to handle unexpected values
    endcase
end

endmodule