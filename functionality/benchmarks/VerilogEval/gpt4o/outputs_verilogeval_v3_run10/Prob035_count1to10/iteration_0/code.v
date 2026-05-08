module TopModule (
    input clk,        // Clock input
    input reset,      // Reset input, active high
    output reg [3:0] q // 4-bit output to represent the count
);

    // Step 2: Internal Register Declaration
    reg [3:0] counter; // 4-bit register to hold the current count value

    // Step 3: Implement Synchronous Logic
    always @(posedge clk) begin
        // Step 4: Reset Logic
        if (reset) begin
            // Sub-step 4a: If reset is high, set counter to 1
            counter <= 4'b0001;
        end else begin
            // Step 5: Counting Logic
            // Sub-step 5a: Increment the counter by 1
            counter <= counter + 1;

            // Sub-step 5b: If counter reaches 10, reset to 1
            if (counter == 4'b1010) begin
                counter <= 4'b0001; // Reset counter to 1
            end
        end
    end

    // Step 6: Output Assignment
    assign q = counter;

endmodule