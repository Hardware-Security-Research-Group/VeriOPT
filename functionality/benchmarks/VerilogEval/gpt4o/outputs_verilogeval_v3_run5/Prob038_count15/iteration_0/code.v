module TopModule (
    input clk,        // Clock input
    input reset,      // Active high synchronous reset input
    output reg [3:0] q // 4-bit output representing the current count
);

    // Step 2: Register Declaration
    reg [3:0] counter; // 4-bit register to hold the current count value

    // Step 3: Sequential Logic
    always @(posedge clk) begin
        // Step 4: Reset Logic
        if (reset) begin
            // When reset is active high, set the counter to 0
            counter <= 4'b0000;
        end else begin
            // Step 5: Counting Logic
            // Increment the counter by 1
            counter <= counter + 4'b0001;
        end
    end

    // Step 6: Output Assignment
    // Assign the counter value to the output q
    // This is done synchronously with the clock
    always @(posedge clk) begin
        q <= counter;
    end

endmodule