// Step 1: Declare parameters and registers
module TopModule (
    input  clk,
    input  reset,
    input  slowena,
    output [3:0] q
);

// Declare parameters for counter width and maximum count value
parameter COUNTER_WIDTH = 4;
parameter MAX_COUNT = 9;

// Declare registers to store current count value and next count value
reg [COUNTER_WIDTH-1:0] q;

// Step 2: Implement reset and initialization
always @(posedge clk or posedge reset) begin
    // Step 3: Reset counter to 0 when reset input is high
    if (reset) begin
        // Initialize q register to 0
        q <= 4'd0;
    end else begin
        // Step 4: Increment q register by 1 when slowena input is high
        if (slowena) begin
            // Step 5: Check if current count value is equal to maximum count value (9)
            if (q == MAX_COUNT) begin
                // Reset q register to 0
                q <= 4'd0;
            end else begin
                // Increment q register by 1
                q <= q + 4'd1;
            end
        end
    end
end

// No additional code is needed as the output is already assigned to q

endmodule