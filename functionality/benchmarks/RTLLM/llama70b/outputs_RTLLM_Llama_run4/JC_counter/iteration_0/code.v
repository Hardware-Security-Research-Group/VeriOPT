module JC_counter(
    input clk,
    input rst_n,
    output reg [63:0] Q
);

// Step 1: Declare the module with input ports clk and rst_n, and output port Q
// The width of the output port Q is defined as 64 bits

always @(posedge clk or negedge rst_n) begin
    // Step 2: Initialize the counter value to 0 when the reset signal is low
    if (!rst_n) begin
        Q <= 64'd0;
    end else begin
        // Step 3: Update the counter value on every rising edge of the clock signal
        // Step 4: Update the counter value based on the value of the least significant bit Q[0]
        if (Q[0] == 1'b0) begin
            // Step 4: Increment the counter by shifting the current value to the right and appending a 1
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Step 4: Decrement the counter by shifting the current value to the right and appending a 0
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule