module gray_counter8(
    input wire clk,    // Clock signal
    input wire rst,    // Synchronous active-high reset
    output reg [7:0] count  // Output: Gray code sequence
);

// Step 2: Internal Registers
reg [7:0] binary_count;   // Internal binary counter

// Step 3: Synchronous Reset
always @(posedge clk) begin
    if (rst) begin
        // Reset the binary counter to 0 when reset is high
        binary_count <= 8'd0;
    end else begin
        // Step 4: Binary Counter Logic
        // Increment the binary counter by 1
        binary_count <= binary_count + 8'd1;
    end
end

// Step 5: Binary to Gray Code Conversion
always @(posedge clk) begin
    if (rst) begin
        // Reset the Gray code count to 0 when reset is high
        count <= 8'd0;
    end else begin
        // Convert the binary counter to Gray code
        count <= binary_count ^ (binary_count >> 1);
    end
end

// Note: Step 6: Output Assignment is handled implicitly 
// by the assignment of 'count' in the always block.

endmodule