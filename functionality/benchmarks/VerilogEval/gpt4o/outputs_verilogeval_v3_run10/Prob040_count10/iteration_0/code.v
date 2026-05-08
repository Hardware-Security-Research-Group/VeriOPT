module TopModule (
    input clk,        // Input clock signal
    input reset,      // Input reset signal (active high)
    output reg [3:0] q // 4-bit output representing the count
);

    // Step 2: Declare a 4-bit register to hold the current count value
    reg [3:0] count;

    // Step 3: Always block for counting logic
    always @(posedge clk) begin
        // Check if the reset signal is active
        if (reset) begin
            // Sub-step 3a: Reset the count to 0
            count <= 4'd0;
        end else begin
            // Sub-step 3b: Counting logic
            if (count < 4'd9) begin
                // Increment the count if less than 9
                count <= count + 1'd1;
            end else begin
                // Reset the count back to 0 if it reaches 9
                count <= 4'd0;
            end
        end
    end

    // Step 4: Assign the count value to the output q
    assign q = count;

endmodule