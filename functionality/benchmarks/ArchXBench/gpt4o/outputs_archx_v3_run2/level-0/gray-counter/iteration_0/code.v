module gray_counter8(
    input wire clk,       // Clock signal
    input wire rst,       // Synchronous active-high reset
    output wire [7:0] count  // Output: Gray code sequence
);

    // Step 2: Define Registers
    reg [7:0] binary_count; // Register to hold the current binary count
    reg [7:0] gray_count;   // Register to hold the current Gray code value

    // Step 3: Clock and Reset Logic
    always @(posedge clk) begin
        // Substep 3a: Reset Logic
        if (rst) begin
            binary_count <= 8'd0;  // If reset is high, set binary_count to 0
        end else begin
            // Substep 3b: Binary Counter Increment
            binary_count <= binary_count + 8'd1; // Increment binary_count by 1
        end
    end

    // Step 4: Binary to Gray Code Conversion
    always @(posedge clk) begin
        if (rst) begin
            gray_count <= 8'd0;  // Ensure gray_count is reset to 0 when rst is high
        end else begin
            gray_count <= binary_count ^ (binary_count >> 1); // Convert binary to Gray code
        end
    end

    // Step 5: Output Assignment
    assign count = gray_count; // Assign Gray code value to the output

endmodule