module gray_counter8(
    input wire clk,         // Input clock signal
    input wire rst,         // Synchronous active-high reset
    output reg [7:0] count  // Output: 8-bit Gray code sequence
);

    // Step 2: Declare internal register
    // Register to hold the current binary count
    reg [7:0] binary_counter;

    // Step 3: Synchronous reset and binary counter
    // Always block to handle clock edge and reset
    always @(posedge clk) begin
        if (rst) begin
            // Reset condition: Set binary_counter to zero
            binary_counter <= 8'b0;
        end else begin
            // Increment binary_counter on each clock cycle
            binary_counter <= binary_counter + 1;
        end
    end

    // Step 4: Convert binary to Gray code and assign to count
    // Always block to compute Gray code from binary_counter
    always @(*) begin
        // Gray code conversion using XOR operation
        count = binary_counter ^ (binary_counter >> 1);
    end

endmodule