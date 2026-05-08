// Step 1: State Encoding
// Define the states A, B, C, and D using a 2-bit binary encoding
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 2: State Transition Logic and Step 3: Output Logic
// Implement the state transition table and output logic
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 4: Reset Logic
// Implement an asynchronous reset that is triggered by the negedge of the areset signal
reg [1:0] state; // Declare a 2-bit reg type to store the current state
// Step 5: Sequential Logic
// Use a reg type to declare the state register and the output signal
// Use an always block with a posedge clock trigger to update the state register and the output signal
always @(posedge clk or negedge areset) begin
    // Step 4: Reset Logic
    // Fix: Reset the output signal as well when areset is low
    if (!areset) begin
        // Reset the FSM to state A
        state <= A;
        out <= 0; // Reset the output signal as well
    end else begin
        // Step 2: State Transition Logic
        case (state)
            A: begin
                if (in == 0) state <= A;
                else state <= B;
            end
            B: begin
                if (in == 0) state <= C;
                else state <= B;
            end
            C: begin
                if (in == 0) state <= A;
                else state <= D;
            end
            D: begin
                if (in == 0) state <= C;
                else state <= B;
            end
        endcase
    end
end

// Step 3: Output Logic
// The output signal (out) should be 0 for states A, B, and C, and 1 for state D
// Step 6: Module Instantiation
// Define the module TopModule with the specified input and output ports
// This step is implemented by the module definition above
always @(state) begin
    case (state)
        A, B, C: out <= 0;
        D: out <= 1;
    endcase
end

endmodule