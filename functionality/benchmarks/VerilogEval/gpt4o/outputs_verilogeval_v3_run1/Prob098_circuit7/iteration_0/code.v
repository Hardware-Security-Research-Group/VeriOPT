module TopModule (
    input clk,     // Input: Clock signal
    input a,       // Input: Signal 'a'
    output reg q   // Output: Signal 'q'
);

    // Step 3: Always block for sequential logic
    always @(posedge clk) begin
        // Step 4: Logic Implementation within Always Block
        if (a == 0) begin
            q <= 1;  // If 'a' is 0, set 'q' to 1
        end else begin
            q <= 0;  // If 'a' is 1, set 'q' to 0
        end
    end

endmodule