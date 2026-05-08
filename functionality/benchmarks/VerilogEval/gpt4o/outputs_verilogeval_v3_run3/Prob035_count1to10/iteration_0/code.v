module TopModule(
    input clk,      // Clock signal
    input reset,    // Synchronous active high reset
    output reg [3:0] q // 4-bit output for the counter value
);

    // Step 2: Declare a 4-bit register to hold the current count value
    reg [3:0] count;

    // Step 3: Sequential logic for counting
    always @(posedge clk) begin
        if (reset) begin
            // Reset condition: set count to 1
            count <= 4'd1;
        end else begin
            if (count < 4'd10) begin
                // Increment count if less than 10
                count <= count + 4'd1;
            end else begin
                // Wrap around condition: set count to 1
                count <= 4'd1;
            end
        end
    end

    // Step 4: Output assignment
    // Assign the value of the count register to the output q
    always @(*) begin
        q = count;
    end

endmodule