// Step 1: Declare the module name as TopModule with the specified input and output ports.
module TopModule(
    input  clk,
    input  enable,
    input  S,
    input  A,
    input  B,
    input  C,
    output reg Z
);

// Step 2: Define the parameters and variables required for the implementation
reg [7:0] Q; // 8-bit shift register
reg [2:0] address; // 3-bit address for the multiplexer

// Fix 1: Initialize the Q register to 0
initial begin
    Q = 8'b0;
end

// Step 3: Create an 8-bit shift register using 8 D-type flip-flops
always @(posedge clk) begin
    // Step 4: Connect the input S to the input of Q[0], and enable the shift register using the enable input
    if (enable) begin
        // Fix 2: Shift the bits to the right when the enable input is high
        Q[7] <= S;
        for (int i = 6; i >= 0; i--) begin
            Q[i] <= Q[i+1];
        end
    end else begin
        // Fix 3: Hold the current value when the enable input is low
        Q <= Q; 
    end
end

// Step 5: Create a 3-input multiplexer using the inputs A, B, and C to select one of the outputs from Q[0] to Q[7]
always @(*) begin
    // Step 6: Connect the output of the multiplexer to the output Z
    address = {A, B, C}; // Create a 3-bit address
    case (address)
        3'b000: Z = Q[0];
        3'b001: Z = Q[1];
        3'b010: Z = Q[2];
        3'b011: Z = Q[3];
        3'b100: Z = Q[4];
        3'b101: Z = Q[5];
        3'b110: Z = Q[6];
        3'b111: Z = Q[7];
        default: 
            // Fix 4: Set the default value to 0 instead of 1'bx
            Z = 1'b0; 
    endcase
end

// Step 7: Ensure that all sequential logic is triggered on the positive edge of the clock signal clk
// Already implemented in the always @(posedge clk) block

// Step 8: Combine the 8-bit shift register and the 3-input multiplexer to implement the desired circuit
// Already implemented above

endmodule