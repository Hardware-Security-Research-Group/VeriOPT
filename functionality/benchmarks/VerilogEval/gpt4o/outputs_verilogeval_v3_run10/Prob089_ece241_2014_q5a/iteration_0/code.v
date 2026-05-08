module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// State definitions
parameter IDLE = 1'b0;
parameter COMPLEMENT = 1'b1;

// Registers
reg state;       // Current state
reg carry;       // Carry bit for 2's complement
reg z_reg;       // Register to hold the output value

// Asynchronous reset logic and state transition
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 4: Asynchronous Reset Logic
        state <= IDLE;  // Reset to IDLE state
        carry <= 1'b0;  // Reset carry
        z_reg <= 1'b0;  // Reset output register
    end else begin
        // Step 5: State Transition Logic
        case (state)
            IDLE: begin
                // Transition from IDLE to COMPLEMENT
                state <= COMPLEMENT;
                carry <= 1'b1;  // Initialize carry to 1 for 2's complement
            end
            COMPLEMENT: begin
                // Complement logic and carry management
                z_reg <= x ^ carry;  // 2's complement operation on the input bit
                carry <= carry & ~x; // Update carry based on input and current carry
            end
        endcase
    end
end

// Step 6: Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        z <= 1'b0;  // Reset output on asynchronous reset
    end else begin
        z <= z_reg; // Update output with the registered value
    end
end

endmodule