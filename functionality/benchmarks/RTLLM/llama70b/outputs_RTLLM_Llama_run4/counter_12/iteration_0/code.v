module counter_12(
    input rst_n, 
    input clk, 
    input valid_count,
    output reg [3:0] out
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Initialize the output register
always @(posedge clk or negedge rst_n) begin
    // Step 2: Initialize the output register to 0 when the reset signal is active
    if (!rst_n) begin
        out <= 4'b0000;
    end else begin
        // Step 3: Implement the counting logic
        if (valid_count) begin
            // Check if the current count value is equal to 4'd11
            if (out == 4'd11) begin
                // If the current count value is equal to 4'd11, reset the counter to 0
                out <= 4'b0000;
            end else begin
                // Otherwise, increment the output register by 1
                out <= out + 1;
            end
        end else begin
            // Step 4: Handle the case when valid_count is 0
            // If valid_count is 0, the counter should stop, and the output register out should remain unchanged
            out <= out;
        end
    end
end

endmodule