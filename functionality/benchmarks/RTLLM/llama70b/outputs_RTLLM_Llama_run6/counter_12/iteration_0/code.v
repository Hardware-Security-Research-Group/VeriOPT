module counter_12 (
    input rst_n,
    input clk,
    input valid_count,
    output reg [3:0] out
);

// step 1: Declare the module
// The module name is counter_12, and it has input ports rst_n, clk, and valid_count, and output port out.

// step 2: Define the output register
// The output register out is a 4-bit register that stores the current count value.

always @(posedge clk or negedge rst_n) begin
    // step 3: Reset logic
    // Check if the reset signal rst_n is active (i.e., !rst_n).
    if (!rst_n) begin
        // If active, reset the output register out to 0 (4'b0000).
        out <= 4'b0000;
    end else begin
        // step 4: Counting logic
        // Check if the valid_count signal is active (i.e., valid_count == 1).
        if (valid_count) begin
            // If active, check if the current count value out is equal to the maximum count value (4'd11).
            if (out == 4'd11) begin
                // If equal, wrap around and reset the output register out to 0 (4'b0000).
                out <= 4'b0000;
            end else begin
                // Otherwise, increment the output register out by 1.
                out <= out + 1;
            end
        end else begin
            // step 5: Idle logic
            // If valid_count is 0, the counter remains unchanged, and the output register out retains its current value.
            out <= out;
        end
    end
end

// step 6: Always block
// The always block is sensitive to the positive edge of the clock signal clk and the negative edge of the reset signal rst_n.

endmodule