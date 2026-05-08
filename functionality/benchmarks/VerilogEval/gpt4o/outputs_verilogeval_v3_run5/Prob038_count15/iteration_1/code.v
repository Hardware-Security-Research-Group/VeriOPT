module TopModule (
    input clk,        // Clock input
    input reset,      // Active high synchronous reset input
    output reg [3:0] q // 4-bit output representing the current count
);

    // Fix 1: Register Declaration
    // A 4-bit register to hold the current count value
    reg [3:0] counter;

    // Fix 2: Sequential Logic
    // Ensure reset logic is handled synchronously
    always @(posedge clk) begin
        // Fix 3: Reset Logic
        if (reset) begin
            // When reset is active high, set the counter to 0
            counter <= 4'b0000;
        end else begin
            // Counting Logic
            // Increment the counter by 1
            counter <= counter + 4'b0001;
        end
    end

    // Fix 4: Output Assignment
    // Directly assign the counter value to the output q
    // Ensure q is updated synchronously with the clock
    always @(posedge clk) begin
        q <= counter;
    end

endmodule