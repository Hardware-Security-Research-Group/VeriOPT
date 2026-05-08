// Module TopModule to detect any edge in the input signal
module TopModule(
    input clk, // clock signal
    input [7:0] in, // 8-bit input signal
    output reg [7:0] anyedge // 8-bit output signal to indicate any edge
);

// Declare internal register to store the previous values of the input
reg [7:0] prev_in; // internal register to store the previous values of the input
// Initialize prev_in to 0 to avoid any unexpected behavior
initial prev_in = 8'b0; // initialize prev_in to 0

// Implement the logic to detect any edge
// Use always block to trigger on the positive edge of the clock
always @(posedge clk) begin
    // Detect any edge by comparing the current value with the previous value
    anyedge <= (in ^ prev_in); // XOR operation to detect any edge
    // Update the internal register with the current values of the input vector
    prev_in <= in; // update prev_in with the current value of in
end

endmodule