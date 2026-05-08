module TopModule (
    input clk,       // Clock signal
    input reset,     // Active high synchronous reset
    output reg [9:0] q // 10-bit output for the counter
);

    // Step 2: Counter Logic
    // Register to store the current count value
    reg [9:0] counter;

    // Step 2 & 3: Implementing the counter and reset logic
    always @(posedge clk) begin
        if (reset) begin
            // Step 3: Reset Logic
            // If reset is active, set counter to 0
            counter <= 10'b0;
        end else begin
            // Step 4: Counting Logic
            // If counter reaches 999, reset it to 0
            if (counter == 10'd999) begin
                counter <= 10'b0;
            end else begin
                // Otherwise, increment the counter
                counter <= counter + 1'b1;
            end
        end
    end

    // Step 5: Output Assignment
    // Assign the counter value to the output q
    assign q = counter;

endmodule