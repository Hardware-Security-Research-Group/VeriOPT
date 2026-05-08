module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: Define states using one-hot encoding
parameter A = 2'b01; // State A
parameter B = 2'b10; // State B

// Step 3: Declare state registers
reg [1:0] state, next_state;

// Step 4: Asynchronous reset logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset state to A
        state <= A;
    end else begin
        // Update state to next_state
        state <= next_state;
    end
end

// Step 6: Next state logic
always @(*) begin
    case (state)
        A: begin
            if (x == 0)
                next_state = A; // Stay in A
            else
                next_state = B; // Transition to B
        end
        B: begin
            if (x == 0)
                next_state = B; // Stay in B
            else
                next_state = B; // Stay in B
        end
        default: next_state = A; // Default state
    endcase
end

// Step 7: Output logic
always @(*) begin
    case (state)
        A: begin
            if (x == 0)
                z = 0; // Output 0
            else
                z = 1; // Output 1
        end
        B: begin
            if (x == 0)
                z = 1; // Output 1
            else
                z = 0; // Output 0
        end
        default: z = 0; // Default output
    endcase
end

endmodule