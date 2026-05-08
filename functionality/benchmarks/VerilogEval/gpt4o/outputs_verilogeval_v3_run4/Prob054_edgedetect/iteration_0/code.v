module TopModule (
    input wire clk,          // Step 1: Input - Clock signal
    input wire [7:0] in,     // Step 1: Input - 8-bit vector signal
    output reg [7:0] pedge   // Step 1: Output - 8-bit vector for positive edge detection
);

// Step 2: Declare an 8-bit register to store the previous state of the input vector
reg [7:0] prev_state;

// Step 3: Use an always block to implement the edge detection logic
always @(posedge clk) begin
    // Step 4: Update the previous state with the current input vector
    prev_state <= in;
    
    // Step 5: Detect positive edges for each bit in the input vector
    // If a bit changes from 0 to 1, set the corresponding bit in pedge to 1
    pedge <= (in & ~prev_state);
end

endmodule