// Module Declaration: gray_counter8
module gray_counter8(
    input wire clk,          // Clock signal
    input wire rst,          // Synchronous active-high reset
    output reg [7:0] count   // Output: Gray code sequence
);

    // Internal Registers
    reg [7:0] binary_count;  // 8-bit register to hold the binary count value

    // Binary Counter Logic
    always @(posedge clk) begin
        // Check for active-high reset
        if (rst) begin
            // Reset the binary counter to 0
            binary_count <= 8'b0;
        end else begin
            // Increment the binary counter on each rising edge of clk
            binary_count <= binary_count + 1;
        end
    end

    // Binary to Gray Code Conversion
    always @(posedge clk) begin
        // Convert binary count to Gray code
        count <= binary_count ^ (binary_count >> 1);
    end

endmodule