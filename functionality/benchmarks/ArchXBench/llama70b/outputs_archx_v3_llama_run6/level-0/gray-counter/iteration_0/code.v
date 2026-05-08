module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Internal Binary Counter
reg [7:0] binary_count; // Declare an 8-bit register to store the binary count value
always @(posedge clk or posedge rst) begin // Implement a synchronous increment operation on the binary count value
    if (rst) begin // Reset the binary count value to 0 on the active-high reset signal
        binary_count <= 8'd0;
    end else begin
        binary_count <= binary_count + 1'd1; // Increment the binary count value
    end
end

// Step 2: Binary to Gray Code Conversion
// Use the formula `gray = binary ^ (binary >> 1)` to convert the binary count value to Gray code
wire [7:0] gray_code; // Declare a wire to store the Gray code value
assign gray_code = binary_count ^ (binary_count >> 1); // Implement the binary to Gray code conversion

// Step 3: Glitch-Free Gray Code Sequence
// Ensure that the Gray code output is updated only on the rising edge of the clock signal
reg [7:0] gray_code_reg; // Declare a registered output to prevent glitches on the Gray code output
always @(posedge clk or posedge rst) begin
    if (rst) begin
        gray_code_reg <= 8'd0; // Reset the registered output to 0 on the active-high reset signal
    end else begin
        gray_code_reg <= gray_code; // Update the registered output with the Gray code value
    end
end

// Step 4: Reliable Reset Behavior
// Reset the internal binary counter and Gray code output to 0 on the active-high reset signal
// Already implemented in the previous steps

// Step 5: Output Assignment
// Assign the converted Gray code value to the output port `count[7:0]`
assign count = gray_code_reg; // Assign the registered Gray code output to the output port

endmodule