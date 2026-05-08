// JC_counter: 64-bit Johnson Counter Implementation

module JC_counter (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [63:0] Q // 64-bit register representing the current count value
);

// Implementation Step 2: Register Declaration
// Q is already declared as a 64-bit output register to store the current state of the counter

// Implementation Step 3: Always Block for Sequential Logic
always @(posedge clk or negedge rst_n) begin
    // Implementation Step 4: Reset Condition
    if (!rst_n) begin
        // If reset is active (low), set the counter value to 0
        Q <= 64'd0;
    end else begin
        // Implementation Step 5: Johnson Counter Logic
        if (Q[0] == 0) begin
            // If the least significant bit Q[0] is 0,
            // shift right and set the most significant bit Q[63] to 1
            Q <= {1'b1, Q[63:1]};
        end else begin
            // If the least significant bit Q[0] is 1,
            // shift right and set the most significant bit Q[63] to 0
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule