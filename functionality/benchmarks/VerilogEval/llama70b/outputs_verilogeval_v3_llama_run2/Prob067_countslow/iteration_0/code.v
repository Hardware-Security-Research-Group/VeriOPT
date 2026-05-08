module TopModule(
    input clk,
    input reset,
    input slowena,
    output [3:0] q
);

// Step 2: Declare a 4-bit register q to store the count value.
reg [3:0] q;

// Step 3: Declare a parameter WIDTH to represent the width of the counter.
parameter WIDTH = 4;

// Step 4: Implement the counter logic using a always block that is triggered on the positive edge of the clock.
always @(posedge clk) begin
    // Step 5: Inside the always block, check if the reset input is high. If it is, reset the counter to 0.
    if (reset) begin
        // Reset the counter to 0.
        q <= 4'd0;
    end else begin
        // Step 6: If the reset input is not high, check if the slowena input is high. If it is, increment the counter.
        if (slowena) begin
            // Check if the counter has reached the maximum value (9).
            if (q == 4'd9) begin
                // Step 7: If the counter reaches 9, reset it to 0 on the next clock cycle.
                q <= 4'd0;
            end else begin
                // Increment the counter.
                q <= q + 4'd1;
            end
        end
    end
end

// No need for Step 8 as it is already implemented in the always block above.

endmodule