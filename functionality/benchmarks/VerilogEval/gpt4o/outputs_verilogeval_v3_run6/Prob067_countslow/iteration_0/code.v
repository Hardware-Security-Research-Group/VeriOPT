module TopModule (
    input clk,        // Clock input
    input reset,      // Active-high synchronous reset
    input slowena,    // Enable signal for counter
    output [3:0] q    // 4-bit output for the counter
);

    // Step 2: Register Declaration
    reg [3:0] counter; // 4-bit register to hold the counter value

    // Step 3: Synchronous Logic with Clock Edge
    always @(posedge clk) begin
        // Step 4: Synchronous Reset Logic
        if (reset) begin
            // If reset is high, set counter to 0
            counter <= 4'd0;
        end else if (slowena) begin
            // Step 5: Conditional Counting Logic
            // If slowena is high, increment the counter
            if (counter == 4'd9) begin
                // Wrap the counter to 0 if it reaches 9
                counter <= 4'd0;
            end else begin
                // Increment the counter
                counter <= counter + 1;
            end
        end
    end

    // Step 6: Output Assignment
    assign q = counter; // Assign the value of counter to output q

endmodule