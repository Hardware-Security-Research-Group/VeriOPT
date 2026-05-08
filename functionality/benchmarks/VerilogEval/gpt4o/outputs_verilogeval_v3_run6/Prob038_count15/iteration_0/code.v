module TopModule (
    input clk,       // Clock input
    input reset,     // Active high synchronous reset
    output reg [3:0] q // 4-bit output for the counter
);

    // Register to hold the current count value
    reg [3:0] counter;

    // Step 2: Synchronous reset and counter logic
    always @(posedge clk) begin
        // Step 2a: Synchronous reset logic
        if (reset) begin
            counter <= 4'b0000; // Reset counter to 0
        end else begin
            // Step 3: Counter logic
            counter <= counter + 1'b1; // Increment counter
        end
    end

    // Step 4: Output assignment
    always @(*) begin
        q = counter; // Assign counter value to output q
    end

endmodule