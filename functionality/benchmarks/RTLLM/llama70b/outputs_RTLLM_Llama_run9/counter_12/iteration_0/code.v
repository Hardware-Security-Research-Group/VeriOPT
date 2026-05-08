module counter_12 (
    input rst_n,
    input clk,
    input valid_count,
    output reg [3:0] out
);

// Step 1: Module Declaration (already done in the module header)

// Step 2: Reset Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // If reset signal is active, reset the counter to 0
        // Step 2: Reset the output register to 0
        out <= 4'b0000;
    end else if (valid_count) begin // If valid_count signal is active, increment the counter
        // Step 3: Counting Logic
        if (out == 4'd11) begin // Check if the current count value is equal to 4'd11 (maximum count value)
            // Step 3: Wrap around and reset the counter to 0
            out <= 4'b0000;
        end else begin
            // Step 3: Increment the output register by 1
            out <= out + 1;
        end
    end else begin // If valid_count signal is 0, pause the counter
        // Step 4: Pause Logic
        // Do nothing, the counter will stop, and the output register remains unchanged
    end
end

// Step 5: Output Assignment (already done implicitly in the always block)

endmodule