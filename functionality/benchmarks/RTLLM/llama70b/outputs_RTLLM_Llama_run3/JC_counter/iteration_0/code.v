// Step 1: Module Declaration
module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 2: Register Declaration
// The 64-bit register Q is already declared in the module declaration

// Implementation of the counter
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset Logic
    if (~rst_n) begin
        // Reset the counter value (Q) to 0
        Q <= 64'd0;
    end else begin
        // Step 4: Counter Update Logic
        if (Q[0] == 1'b0) begin
            // Increment counter: shift current value (Q[63:1]) to the right and append a 1 at the most significant bit position
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Decrement counter: shift current value (Q[63:1]) to the right and append a 0 at the most significant bit position
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule