module TopModule(
    input clk,          // Clock signal
    input reset,        // Active high synchronous reset
    input slowena,      // Control signal to enable counting
    output reg [3:0] q  // 4-bit output representing the counter value
);

    // Step 2: Implement Synchronous Reset Logic
    always @(posedge clk) begin
        // Step 2a: Check if reset is high
        if (reset) begin
            // Step 2b: Reset q to 0
            q <= 4'b0000;
        end
        else begin
            // Step 3: Implement Counter Increment Logic
            // Step 3a: Check if slowena is high
            if (slowena) begin
                // Step 3b: Increment q
                if (q == 4'b1001) begin
                    // Step 3c: Wrap q back to 0 after reaching 9
                    q <= 4'b0000;
                end
                else begin
                    q <= q + 1;
                end
            end
        end
    end

    // Step 4: Connect the Output
    // Step 4a: q is already declared as an output reg 
    // No additional connections are needed as q is directly output

endmodule