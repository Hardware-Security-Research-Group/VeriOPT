module TopModule (
    input clk,          // Clock signal
    input reset,        // Synchronous active high reset
    input slowena,      // Enable signal for counting
    output reg [3:0] q  // 4-bit output for the counter value
);

    // Register Declaration
    reg [3:0] counter; // 4-bit register to hold the current count value

    // Sequential Logic: Always block triggered on positive edge of clock
    always @(posedge clk) begin
        // Step 3: Reset Logic
        if (reset) begin
            // If reset is high, set counter to 0
            counter <= 4'd0;
        end else if (slowena) begin
            // Step 3: Counting Logic
            // If slowena is high, increment the counter
            if (counter < 4'd9) begin
                // If counter is less than 9, increment it
                counter <= counter + 4'd1;
            end else begin
                // If counter is 9, wrap around to 0
                counter <= 4'd0;
            end
        end
    end

    // Step 4: Output Logic
    // Assign the counter value to the output q
    always @(*) begin
        q = counter;
    end

endmodule