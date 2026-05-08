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
reg [7:0] prev_A; // Register to hold the previous value of A
reg [7:0] prev_B; // Register to hold the previous value of B

// Step 2: Multiplication Loop
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset Condition
    if (~rst_n) begin
        // Reset all registers
        product = 0; // Initialize product to 0
        count = 0; // Initialize count to 0
        shift_A = 0; // Initialize shift_A to 0
        start = 0; // Initialize start flag to 0
        prev_A = 0; // Initialize prev_A to 0
        prev_B = 0; // Initialize prev_B to 0
    end else begin
        // Store the previous values of A and B
        if (prev_A !== A || prev_B !== B) begin
            // Fix 1: Restart the multiplication process when A or B changes
            prev_A = A; // Update prev_A
            prev_B = B; // Update prev_B
            start = 1; // Set start flag to 1
            count = 0; // Reset count
            product = 0; // Reset product
            shift_A = A; // Initialize shift_A to A
        end

        // Step 4: Bit Checking and Addition
        if (start == 1) begin
            if (count < 8) begin
                // Fix 2: Perform bit checking and addition
                if (B[count] == 1) begin
                    // Add shifted A to product
                    product = product + (shift_A << count);
                end
                // Step 5: Shifting
                shift_A = shift_A << 1; // Shift A left by one bit
                count = count + 1; // Increment count
            end else begin
                // Fix 3: Stop the multiplication process when count reaches 8
                start = 0; // Reset start flag
            end
        end else begin
            // Fix 4: Reset product to 0 when start flag is 0
            product = 0; // Reset product
        end
    end
end

endmodule