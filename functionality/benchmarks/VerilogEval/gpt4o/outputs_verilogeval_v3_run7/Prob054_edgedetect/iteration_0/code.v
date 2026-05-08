module TopModule (
    input clk,             // Clock signal
    input [7:0] in,        // 8-bit input signal
    output reg [7:0] pedge // 8-bit output for positive edge detection
);

// Step 2: Register Declarations
reg [7:0] prev_in; // Register to store the previous state of the input

// Step 3: Positive Edge Detection Logic
always @(posedge clk) begin
    // Sub-step 3a: Check for positive edge
    // For each bit, detect a rising edge: current bit is 1 and previous bit is 0
    pedge <= (in & ~prev_in);

    // Step 4: Update Previous State
    // Update prev_in with the current state of in
    prev_in <= in;
end

// Step 5: Output Assignment
// The pedge register is already assigned to the output through continuous assignment
endmodule