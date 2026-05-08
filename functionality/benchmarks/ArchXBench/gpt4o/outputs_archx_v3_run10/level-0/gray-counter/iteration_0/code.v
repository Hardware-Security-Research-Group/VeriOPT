module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

    // **Step 2: Register Declarations**
    // Internal binary counter to hold the binary count
    reg [7:0] binary_counter;
    // Gray code register to store the converted Gray code value
    reg [7:0] gray_code;

    // **Step 3: Synchronous Reset and Step 4: Binary Counting**
    // Always block for synchronous operations, triggered on the rising edge of clk
    always @(posedge clk) begin
        if (rst) begin
            // Synchronous reset: if rst is high, reset the binary_counter to 0
            binary_counter <= 8'd0;
        end else begin
            // Increment the binary_counter
            binary_counter <= binary_counter + 1'b1;
        end
        
        // **Step 5: Binary to Gray Code Conversion**
        // Convert binary_counter to Gray code using XOR operation
        gray_code <= binary_counter ^ (binary_counter >> 1);
    end

    // **Step 6: Assign Output**
    // Continuously assign the value of gray_code to the output count
    assign count = gray_code;

endmodule