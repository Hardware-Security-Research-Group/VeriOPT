module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 2: Define State Parameters
localparam state_A = 1'b0; // State A
localparam state_B = 1'b1; // State B

// Step 3: Declare State Register
reg current_state; 

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= state_B; // Reset to state B
    end else begin
        // Step 5: State Transition Logic
        case (current_state)
            state_A: begin
                if (in == 0) begin
                    current_state <= state_B; // A --0--> B
                end else begin
                    current_state <= state_A; // A --1--> A
                end
            end
            state_B: begin
                if (in == 0) begin
                    current_state <= state_A; // B --0--> A
                end else begin
                    current_state <= state_B; // B --1--> B
                end
            end
        endcase
    end
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        state_A: out = 1'b0; // Output is 0 in state A
        state_B: out = 1'b1; // Output is 1 in state B
    endcase
end

endmodule