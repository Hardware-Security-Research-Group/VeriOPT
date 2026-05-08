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
        // Fix: Ensure proper reset of state and carry
        state <= IDLE;  // Reset to IDLE state
        carry <= 1'b0;  // Reset carry
        z_reg <= 1'b0;  // Reset output register
    end else begin
        // State Transition Logic
        case (state)
            IDLE: begin
                // Fix: Properly handle transition to COMPLEMENT state
                if (x == 1'b1) begin
                    state <= COMPLEMENT;
                    carry <= 1'b1;  // Initialize carry to 1 for the first 0 to 1 transition
                end
            end
            COMPLEMENT: begin
                // Fix: Correctly complement input bit and manage carry
                z_reg <= x ^ carry;  // 2's complement operation on the input bit
                carry <= carry & ~x; // Update carry based on input and current carry
            end
        endcase
    end
end

// Output Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset output on asynchronous reset
        z <= 1'b0;  // Reset output
    end else begin
        z <= z_reg; // Update output with the registered value
    end
end

endmodule