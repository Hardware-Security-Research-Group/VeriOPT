module TopModule (
    input clk,        // Clock signal
    input reset,      // Active high synchronous reset
    output reg [3:0] q // 4-bit output to represent the count value
);

    // Step 2: Register Declaration
    reg [3:0] count;  // 4-bit register to hold the current count value

    // Step 3: Always Block for Counting Logic
    always @(posedge clk) begin
        // Sub-step 3a: Check for active reset
        if (reset) begin
            count <= 4'd0;  // Reset count to 0
        end
        else begin
            // Sub-step 3b: Increment the count
            if (count == 4'd9) begin
                count <= 4'd0;  // Fix: Reset count to 0 after reaching 9
            end else begin
                count <= count + 1; // Increment count
            end
        end
    end

    // Step 4: Output Assignment
    always @(posedge clk) begin
        q <= count; // Fix: Synchronize output q with count
    end

endmodule