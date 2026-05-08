module pe (
    input wire clk,        // Clock signal
    input wire rst,        // Reset signal
    input wire [31:0] a,   // 32-bit input operand A
    input wire [31:0] b,   // 32-bit input operand B
    output reg [31:0] c    // 32-bit accumulated result
);

    // Implementation Step 2: Declare the internal register
    // Register to store the accumulated result

    // Implementation Step 3: Create always block for synchronous operations
    always @(posedge clk or posedge rst) begin
        // Check reset condition
        if (rst) begin
            // Implementation Step 3: Reset logic
            // If reset is active, set the accumulated result to 0
            c <= 32'd0;
        end else begin
            // Implementation Step 4: Accumulate the product of a and b
            // Multiply inputs a and b and add the result to c
            c <= c + (a * b);
        end
    end

endmodule