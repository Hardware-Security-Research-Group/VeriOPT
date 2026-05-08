module TopModule (
    input clk,          // Clock input
    input reset,        // Active high synchronous reset
    output reg [3:0] q  // 4-bit output for the decade counter
);

    // Step 2: Register Declaration
    // Declare a 4-bit register to hold the current count value.
    reg [3:0] count;

    // Step 3: Synchronous Reset Logic
    always @(posedge clk) begin
        // Substep 3a: Check if reset is high to synchronize the reset
        if (reset) begin
            // Substep 3b: Reset count to 0
            count <= 4'b0000;
        end else begin
            // Step 4: Counting Logic
            // Substep 4a: Increment the count
            count <= count + 1;

            // Substep 4b: Roll over to 0 when count reaches 10
            if (count == 4'b1010) begin
                count <= 4'b0000;
            end
        end
    end

    // Step 5: Output Assignment
    // Substep 5a: Assign the value of count to output q
    assign q = count;

endmodule