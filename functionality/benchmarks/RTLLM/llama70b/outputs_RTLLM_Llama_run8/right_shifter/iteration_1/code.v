// Step 1: Module Declaration
module right_shifter(
    input clk, // Clock signal
    input d,   // Input signal to be right-shifted
    output reg [7:0] q // Output signal representing the result of the right shift operation
);

// Step 2: Register Initialization
// Removed the redundant declaration of q here, 
// as it is already declared in the module declaration
initial q = 8'b0; // Initialize the register q to 0

// Step 3: Right Shift Operation
always @(posedge clk) begin // Always block sensitive to the positive edge of clk
    // Step 4: Insert Input Bit and Right Shift Operation
    // Right shift the contents of q by 1 bit and insert the input bit d into the most significant position
    q <= {d, q[7:1]}; // This is equivalent to q[7] = d; and q[6:0] = q[7:1];
end

// Step 5: Output Assignment (Implicitly done in the port declaration)

endmodule