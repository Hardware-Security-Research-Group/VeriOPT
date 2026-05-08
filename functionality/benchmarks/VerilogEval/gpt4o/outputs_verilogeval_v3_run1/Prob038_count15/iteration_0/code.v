module TopModule (
    input clk,           // Clock signal
    input reset,         // Reset signal (active high)
    output reg [3:0] q   // 4-bit output for the counter
);

    // Step 2: Declare Registers
    reg [3:0] count;     // 4-bit register to hold the current counter value

    // Step 3: Implement the Always Block
    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        if (reset) begin
            count <= 4'b0000; // Reset counter to 0 on active high reset
        end else begin
            // Step 5: Counter Increment Logic
            count <= count + 1'b1; // Increment counter
        end
    end

    // Step 6: Output Assignment
    assign q = count; // Assign the current counter value to the output

endmodule