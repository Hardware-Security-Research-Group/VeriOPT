module right_shifter (
    input clk,         // Clock signal used for synchronous operation
    input d,           // Input signal to be right-shifted
    output reg [7:0] q // Output signal representing the result of the right shift operation
);

// Step 2: Initialize the Register
// Initialize the q register to 0
initial begin
    q = 8'b00000000;
end

// Step 3: Implement the Synchronous Right Shift Logic
// Always block sensitive to the positive edge of the clock signal
always @(posedge clk) begin
    // Right shift the register q by 1 bit
    q <= (q >> 1);
    
    // Assign the value of the input d to the most significant bit q[7]
    q[7] <= d;
end

// The output q is directly connected to the q register
// Step 4: Connect the Output
// No additional code needed as q is already declared as a reg type

endmodule