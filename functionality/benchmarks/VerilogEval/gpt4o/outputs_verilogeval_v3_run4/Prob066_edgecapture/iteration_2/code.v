module TopModule (
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

// Register to store the previous state of input 'in'
reg [31:0] prev_in;

// Sequential logic for detection and capture
always @(posedge clk) begin
    if (reset) begin
        out <= 32'b0;      // Reset the output register to 0
        prev_in <= 32'b0;  // Reset the prev_in to 0
    end else begin
        integer i;
        // Loop through each bit of 'in'
        for (i = 0; i < 32; i = i + 1) begin
            // Check if 'prev_in' is 1 and 'in' is 0 for each bit
            if (prev_in[i] == 1'b1 && in[i] == 1'b0) begin
                out[i] <= 1'b1;  // Set the corresponding bit in 'out' to 1
            end
        end
        // Fix: Use bitwise OR to preserve the state of 'out'
        out <= out | (prev_in & ~in);  // Maintain 'out' state by OR with transition detection
        prev_in <= in;  // Update 'prev_in' with the current value of 'in'
    end
end

endmodule