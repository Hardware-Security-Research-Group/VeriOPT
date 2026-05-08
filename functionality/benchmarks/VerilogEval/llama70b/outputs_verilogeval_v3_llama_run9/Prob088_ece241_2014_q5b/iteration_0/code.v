// Step 1: Define the module interface
module TopModule(
    input  clk, 
    input  areset, 
    input  x, 
    output reg z
);

// Step 2: Define the states and their corresponding one-hot encoding
reg [1:0] state; // 2'b01 for A, 2'b10 for B

// Step 3: Implement the state transition logic
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the reset logic
    if (areset) begin
        // Reset the state to A
        state <= 2'b01;
    end else begin
        // Implement the state transition logic based on the given Mealy finite-state machine
        case (state)
            2'b01: begin // State A
                if (x == 0) begin
                    // A --x=0 (z=0)--> A
                    state <= 2'b01;
                end else begin
                    // A --x=1 (z=1)--> B
                    state <= 2'b10;
                end
            end
            2'b10: begin // State B
                if (x == 0) begin
                    // B --x=0 (z=1)--> B
                    state <= 2'b10;
                end else begin
                    // B --x=1 (z=0)--> B
                    state <= 2'b10;
                end
            end
            default: begin
                state <= 2'b01; // Reset to state A by default
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Implement the output logic based on the current state and input x
    case (state)
        2'b01: begin // State A
            if (x == 0) begin
                // If in state A and x is 0, set z to 0
                z = 0;
            end else begin
                // If in state A and x is 1, set z to 1
                z = 1;
            end
        end
        2'b10: begin // State B
            if (x == 0) begin
                // If in state B and x is 0, set z to 1
                z = 1;
            end else begin
                // If in state B and x is 1, set z to 0
                z = 0;
            end
        end
        default: begin
            z = 0; // Default output value
        end
    endcase
end

endmodule