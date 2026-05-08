module JC_counter (
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Initialize the counter value on reset
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // Reset the counter value to 0
        Q <= 64'd0;
    end else begin
        // Step 3: Update the counter value on clock edge
        if (Q[0] == 1'b0) begin
            // Step 4: Increment the counter by shifting the current value to the right and appending a 1
            // Use bitwise shift operators (>>), concatenate the most significant bit with the shifted value
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Step 4: Decrement the counter by shifting the current value to the right and appending a 0
            // Use bitwise shift operators (>>), concatenate the most significant bit with the shifted value
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule