// Define the module gray_counter8 with input and output ports
module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Define the module and ports
// Define internal signals and registers
reg [7:0] bin_count;  // Internal binary counter register
reg [7:0] gray_count; // Internal Gray code register
reg [7:0] bin_next;    // Temporary signal to store the next binary count value

// Step 2: Implement the binary counter
// Use an always block to increment the bin_count register on the rising edge of the clk signal
always @(posedge clk or posedge rst) begin
    // Step 3: Reset the bin_count and gray_count registers when the rst signal is high
    if (rst) begin
        // Step 7: Implement reliable reset behavior
        bin_count <= 8'd0;
        gray_count <= 8'd0;
    end else begin
        // Step 4: Convert binary to Gray code using the formula gray = binary ^ (binary >> 1)
        // Step 6: Ensure glitch-free Gray code sequence
        if (bin_count == 8'd255) begin
            // Handle wrap-around case: Step to reset bin_count to 0 when it reaches 255
            bin_next = 8'd0;
        end else begin
            bin_next = bin_count + 1;
        end
        // Calculate the next Gray code value: Step to convert binary to Gray code
        gray_count <= bin_next ^ (bin_next >> 1);
        // Update the binary counter: Step to increment the binary counter
        bin_count <= bin_next;
    end
end

// Step 5: Assign the Gray code output
// Assign the calculated Gray code value to the output port
assign count = gray_count;

endmodule