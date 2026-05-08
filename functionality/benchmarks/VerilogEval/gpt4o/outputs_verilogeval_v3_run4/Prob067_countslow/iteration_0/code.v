module TopModule (
    input clk,       // Clock signal
    input reset,     // Active high synchronous reset
    input slowena,   // Enable signal for counter increment
    output reg [3:0] q // 4-bit output for the counter value
);

// Step 2: Register Declaration
// 2.a: Declare a 4-bit register 'q' to store the current count value
// This is already done in the output port declaration

// Step 3: Always Block for Synchronous Logic
// 3.a: Create an always block that is triggered on the positive edge of the 'clk' signal
always @(posedge clk) begin
    // 3.b: Handle the synchronous reset condition
    if (reset) begin
        // If 'reset' is high, set 'q' to 0
        q <= 4'b0000;
    end else if (slowena) begin
        // 3.c: If 'slowena' is high, increment the counter
        if (q == 4'b1001) begin
            // If counter reaches 9, wrap around to 0
            q <= 4'b0000;
        end else begin
            // Otherwise, increment the counter
            q <= q + 1;
        end
    end
    // If 'slowena' is low, do nothing and retain the current value of 'q'
end

// Step 4: Output Assignment
// 4.a: The register 'q' itself is directly used as the output of the module
// This is handled by the output port declaration

endmodule