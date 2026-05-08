module TopModule (
    input clk,          // Clock input
    input reset,        // Active high synchronous reset
    output reg [3:0] q  // 4-bit output for the counter
);

    // Step 1: Declare the counter register
    reg [3:0] counter;

    // Step 2: Counter Logic
    always @(posedge clk) begin
        // Step 2a: Check for reset condition
        if (reset) begin
            counter <= 4'd1; // Reset counter to 1
        end else begin
            // Step 2b: Increment the counter
            counter <= counter + 4'd1;
            // Step 2c: Check if counter exceeds 10, reset to 1
            if (counter == 4'd10) begin
                counter <= 4'd1;
            end
        end
    end

    // Step 3: Output Assignment
    assign q = counter; // Assign current counter value to output

endmodule