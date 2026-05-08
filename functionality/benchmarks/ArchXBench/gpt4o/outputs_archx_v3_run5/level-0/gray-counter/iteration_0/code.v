module gray_counter8(
    input wire clk,       // Clock signal
    input wire rst,       // Synchronous active-high reset
    output reg [7:0] count // Output: Gray code sequence
);

// Step 2: Internal Registers
reg [7:0] binary_counter;  // 8-bit binary counter

// Step 3: Reset Logic
always @(posedge clk) begin
    if (rst) begin
        // On reset, set binary counter to zero
        binary_counter <= 8'd0;
    end else begin
        // Step 4: Binary Counter Logic
        // Increment binary counter
        binary_counter <= binary_counter + 1'b1;
    end
end

// Step 5: Binary to Gray Code Conversion
always @(posedge clk) begin
    if (rst) begin
        // Ensure count is zero on reset
        count <= 8'd0;
    end else begin
        // Convert binary counter to Gray code
        count <= binary_counter ^ (binary_counter >> 1);
    end
end

endmodule