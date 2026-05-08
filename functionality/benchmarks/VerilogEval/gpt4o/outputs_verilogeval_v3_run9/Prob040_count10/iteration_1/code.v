module TopModule (
    input clk,          // Clock input
    input reset,        // Active high synchronous reset
    output reg [3:0] q  // 4-bit output for the decade counter
);

    // Declare a 4-bit register to hold the current count value.
    reg [3:0] count;

    // Synchronous Reset and Counting Logic
    always @(posedge clk) begin
        // Fix: Ensure the reset condition is properly synchronized
        if (reset) begin
            // Reset count to 0
            count <= 4'b0000;
        end else begin
            // Fix: Correctly handle the roll-over condition from 9 back to 0
            if (count == 4'b1001) begin
                count <= 4'b0000; // Roll over to 0 after reaching 9
            end else begin
                count <= count + 1; // Increment the count
            end
        end
    end

    // Fix: Assign the value of count to output q properly
    assign q = count;

endmodule