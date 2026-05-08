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
        // Fix: Update 'out' based on transitions detected from 'prev_in' to 'in'
        out <= out | (prev_in & ~in);  // Maintain 'out' state by OR with transition detection
        prev_in <= in;  // Update 'prev_in' with the current value of 'in'
    end
end

endmodule