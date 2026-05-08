// Module declaration
module multi_8bit(
    input clk, // Clock signal
    input rst_n, // Reset signal (active low)
    input [7:0] A, // First 8-bit input operand (representing a multiplicand)
    input [7:0] B, // Second 8-bit input operand (representing a multiplier)
    output reg [15:0] product // 16-bit output representing the product of the two 8-bit inputs (A * B)
);

// Step 1: Initialization
reg [2:0] count; // 3-bit register to keep track of the current bit position in the multiplier B
reg [7:0] shift_A; // Register to hold the shifted value of A
reg start; // Flag to indicate the start of the multiplication process

// Step 2: Multiplication Loop
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset Condition
    if (~rst_n) begin
        // Reset all registers
        product = 0; // Initialize product to 0
        count = 0; // Initialize count to 0
        shift_A = A; // Initialize shift_A to A
        start = 0; // Initialize start flag to 0
    end else if (start == 0) begin
        // Initialize registers before starting the multiplication process
        product = 0; // Initialize product to 0
        count = 0; // Initialize count to 0
        shift_A = A; // Initialize shift_A to A
        start = 1; // Set start flag to 1
    end else if (count < 8) begin
        // Step 4: Bit Checking and Addition
        if (B[count] == 1) begin
            // Add shifted A to product
            product = product + (shift_A << count);
        end
        // Step 5: Shifting
        shift_A = shift_A << 1; // Shift A left by one bit
        count = count + 1; // Increment count
    end
    // No else condition to stop the multiplication process when count reaches 8
end

endmodule