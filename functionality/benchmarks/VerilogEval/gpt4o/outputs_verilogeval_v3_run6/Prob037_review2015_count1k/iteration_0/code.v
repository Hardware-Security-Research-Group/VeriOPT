module TopModule (
    input clk,       // Clock signal
    input reset,     // Active high synchronous reset signal
    output reg [9:0] q // 10-bit output representing the counter value
);

    // Step 2: Register Declaration
    reg [9:0] counter; // 10-bit register to hold the current count value

    // Step 3: Counter Logic
    always @(posedge clk) begin
        // Reset Condition: Synchronous reset of the counter
        if (reset) begin
            counter <= 10'd0; // Reset counter to 0 when reset is active
        end else begin
            // Counting Logic
            if (counter == 10'd999) begin
                counter <= 10'd0; // Reset counter to 0 when it reaches 999
            end else begin
                counter <= counter + 10'd1; // Increment counter by 1
            end
        end
    end

    // Step 4: Output Assignment
    assign q = counter; // Assign the counter value to the output q

endmodule