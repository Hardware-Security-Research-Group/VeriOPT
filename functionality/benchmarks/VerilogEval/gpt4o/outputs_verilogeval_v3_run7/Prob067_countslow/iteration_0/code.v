module TopModule (
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset signal
    input slowena,     // Enable signal to control the counter increment
    output reg [3:0] q // 4-bit output representing the current counter value
);

    // Step 1: Declare the module and ports (done above)
    
    // Step 2: Declare the Counter Register
    // The counter register 'q' is already declared in the output port

    // Step 3: Implement the Always Block for Synchronous Logic
    always @(posedge clk) begin
        // Sub-step 3a: Check if the reset signal is high
        if (reset) begin
            q <= 4'b0000; // If reset is high, set the counter 'q' to 0
        end
        // Sub-step 3b: Otherwise, check if slowena is high
        else if (slowena) begin
            // Sub-step 3c: Increment the counter 'q' and wrap from 9 to 0
            if (q == 4'b1001) begin
                q <= 4'b0000; // Wrap around from 9 to 0
            end else begin
                q <= q + 1'b1; // Increment the counter
            end
        end
    end

    // Step 4: Implement the Output Assignment
    // The output 'q' is directly assigned as it is the counter register

endmodule