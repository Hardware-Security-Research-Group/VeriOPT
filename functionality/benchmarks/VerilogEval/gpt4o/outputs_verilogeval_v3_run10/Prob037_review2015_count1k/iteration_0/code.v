module TopModule (
    input clk,          // Clock signal
    input reset,        // Active high synchronous reset signal
    output reg [9:0] q  // 10-bit output representing the counter value
);

    // Register Declaration
    reg [9:0] counter; // 10-bit register to hold the current count value

    // Always Block for Counter Logic
    always @(posedge clk) begin
        // Synchronous Reset Logic
        if (reset) begin
            // Step 4: If the reset signal is high, set the counter to 0
            counter <= 10'd0;
        end else begin
            // Counting Logic
            if (counter == 10'd999) begin
                // Step 5: If the counter reaches 999, reset it to 0
                counter <= 10'd0;
            end else begin
                // Increment the counter
                counter <= counter + 10'd1;
            end
        end
    end

    // Output Assignment
    // Step 6: Assign the value of the counter register to the output q
    assign q = counter;

endmodule