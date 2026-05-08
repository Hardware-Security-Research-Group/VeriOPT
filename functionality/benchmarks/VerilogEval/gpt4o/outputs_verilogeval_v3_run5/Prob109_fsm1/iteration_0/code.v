module TopModule (
    input clk,       // Clock signal
    input areset,    // Asynchronous reset signal
    input in,        // Input signal
    output reg out   // Output signal
);

// Step 2: State Definition
parameter A = 1'b0; // State A
parameter B = 1'b1; // State B

// Step 3: State Register Declaration
reg current_state;  // Register to hold the current state

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset to state B on high areset
        current_state <= B;
    end else begin
        // Step 5: State Transition Logic
        case (current_state)
            B: begin
                if (in == 1'b0) begin
                    // Transition from State B to State A on input 0
                    current_state <= A;
                end else begin
                    // Remain in State B on input 1
                    current_state <= B;
                end
            end
            A: begin
                if (in == 1'b0) begin
                    // Transition from State A to State B on input 0
                    current_state <= B;
                end else begin
                    // Remain in State A on input 1
                    current_state <= A;
                end
            end
        endcase
    end
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        A: out = 1'b0; // Output 0 in State A
        B: out = 1'b1; // Output 1 in State B
    endcase
end

endmodule