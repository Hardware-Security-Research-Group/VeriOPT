// Module Declaration: pe
module pe (
    input wire clk,          // Clock signal
    input wire rst,          // Reset signal
    input wire [31:0] a,     // 32-bit input operand A
    input wire [31:0] b,     // 32-bit input operand B
    output reg [31:0] c      // 32-bit output for accumulated result
);

    // Register Declaration: c
    // Used to store the accumulated result
    reg [31:0] c;

    // Wire Declaration for Product
    wire [31:0] product;

    // Multiplier Logic
    assign product = a * b; // Multiply inputs a and b

    // Always Block for Accumulation
    always @(posedge clk or posedge rst) begin
        // Step 4a: Check Reset Condition
        if (rst) begin
            c <= 32'b0; // Reset c to 0 if rst is high
        end
        else begin
            // Step 4b: Perform Accumulation
            c <= c + product; // Add product of a and b to c
        end
    end

    // Note: No need for explicit output assignment, as 'c' is directly declared as an output reg

endmodule