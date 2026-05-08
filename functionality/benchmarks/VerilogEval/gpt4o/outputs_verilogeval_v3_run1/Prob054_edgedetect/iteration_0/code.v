module TopModule (
    input wire clk,           // Clock signal
    input wire [7:0] in,      // 8-bit input vector
    output reg [7:0] pedge    // 8-bit output vector for positive edge detection
);

// Register to hold the previous state of the input vector
reg [7:0] in_d;

// Positive Edge Detection Logic
always @(posedge clk) begin
    // Iterate over each bit to detect a 0 to 1 transition
    for (integer i = 0; i < 8; i = i + 1) begin
        // Check for 0 to 1 transition
        if (in[i] == 1 && in_d[i] == 0) begin
            pedge[i] <= 1; // Set corresponding output bit to 1
        end else begin
            pedge[i] <= 0; // Otherwise, set to 0
        end
    end
    
    // Update the previous state register with current input
    in_d <= in;
end

endmodule