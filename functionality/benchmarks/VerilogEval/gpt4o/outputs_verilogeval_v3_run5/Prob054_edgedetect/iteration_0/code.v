module TopModule (
    input wire clk,          // Clock signal
    input wire [7:0] in,     // 8-bit input signal
    output reg [7:0] pedge   // 8-bit output signal for positive edge detection
);

// Step 2: Declare Internal Registers and Wires
reg [7:0] prev_in;          // 2a: Register to store the previous state of input

// Step 3: Implement Edge Detection Logic
always @(posedge clk) begin
    // 3a: Triggered on the positive edge of the clock
    // 3b: Compare each bit of the current input 'in' with 'prev_in'
    pedge = (in & ~prev_in); // 3c & 3d: Set corresponding bit in 'pedge' if positive edge is detected
    // Step 4: Update Previous Input State
    prev_in <= in;           // 4a: Update 'prev_in' with the current value of 'in'
end

// Step 5: Assign Edge Detection Result to Output
// 5a: 'pedge' is assigned directly in the always block above

endmodule