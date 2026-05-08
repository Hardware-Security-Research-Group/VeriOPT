// Module Declaration
module JC_counter (
    input wire clk,          // Clock signal
    input wire rst_n,        // Active-low reset signal
    output reg [63:0] Q      // 64-bit register for the current count value
);

// Step 3: Always block for synchronous operation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset logic
    if (!rst_n) begin
        Q <= 64'b0;          // Reset the counter to 0
    end else begin
        // Step 5: Johnson counter logic
        if (Q[0] == 0) begin
            Q <= {1'b1, Q[63:1]};  // Step 5a: Shift right and append 1
        end else begin
            Q <= {1'b0, Q[63:1]};  // Step 5b: Shift right and append 0
        end
    end
end

endmodule