module TopModule (
    input clk,          // Clock input
    input [7:0] in,     // 8-bit input vector
    output reg [7:0] pedge // 8-bit output for positive edge detection
);

// Step 2: Declare the prev_in register
reg [7:0] prev_in; // Register to hold the previous state of the input

// Step 3: Always block for edge detection
always @(posedge clk) begin
    // Sub-step 3a: Store Previous State
    prev_in <= in; // Update the prev_in register with the current state of in

    // Sub-step 3b: Positive Edge Detection Logic
    pedge <= (in & ~prev_in); // Detect 0 to 1 transitions and set pedge bits
end

endmodule