module TopModule (
    input clk,
    input reset,
    output reg [3:0] q
);

    // Step 2: Declare a 4-bit register 'counter' to hold the count value
    reg [3:0] counter;

    // Step 3: Use an always block to implement synchronous logic triggered by 'clk' and 'reset'
    always @(posedge clk) begin
        // Step 4: Implement reset logic to set 'counter' to 1 when 'reset' is high
        if (reset) begin
            counter <= 4'b0001; // Reset counter to 1
        end
        else begin
            // Step 5: Implement counting logic to increment 'counter'
            if (counter == 4'b1010) begin
                counter <= 4'b0001; // Reset counter back to 1 when it reaches 10
            end
            else begin
                counter <= counter + 1'b1; // Increment counter
            end
        end
    end

    // Step 6: Assign the current value of 'counter' to the output 'q'
    assign q = counter;

endmodule