module TopModule (
    input clk,       // Clock input
    input reset,     // Active high synchronous reset
    output [3:0] q   // 4-bit output for the counter
);

    // Declare a 4-bit register to hold the count value
    reg [3:0] count;

    // Sequential logic block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step3: Implement synchronous reset logic
        if (reset) begin
            // If reset is high, set count to 0
            count <= 4'b0000;
        end else begin
            // Otherwise, increment the count
            count <= count + 1;
        end
    end

    // Step4: Assign the value of count to the output q
    assign q = count;

endmodule