module gray_counter8(
    input wire clk,
    input wire rst,
    output reg [7:0] count
);

    // Step 2: Internal Binary Counter
    // Declare an 8-bit register to hold the binary counter value
    reg [7:0] binary_counter;

    // Step 4: Synchronous Logic
    // Create an always block triggered on the rising edge of the clock
    always @(posedge clk) begin
        // Implement the reset logic
        if (rst) begin
            // Reset the binary counter to zero
            binary_counter <= 8'b0;
        end else begin
            // Increment the binary counter
            binary_counter <= binary_counter + 1;
        end
    end

    // Step 5: Update Gray Code Output
    // Convert binary to Gray code using the formula
    always @* begin
        // count represents the Gray code output
        count = binary_counter ^ (binary_counter >> 1);
    end

endmodule