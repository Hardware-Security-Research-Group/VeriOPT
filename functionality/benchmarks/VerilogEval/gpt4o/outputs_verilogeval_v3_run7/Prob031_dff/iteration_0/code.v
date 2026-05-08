module TopModule (
    input wire clk,  // Step 1: Declare input port for clock signal
    input wire d,    // Step 1: Declare input port for D (data) input
    output reg q     // Step 1: Declare output port for Q
);

// Step 2: Declare a register to store the state of the D flip-flop
// The state of the flip-flop is stored in the register 'q', which is also the output

// Step 3: Implement sequential logic for D flip-flop
// The D flip-flop captures the input 'd' on the rising edge of 'clk'
always @(posedge clk) begin
    q <= d;  // On rising edge of clk, assign input 'd' to register 'q'
end

// Step 4: The output 'q' is automatically updated with the value stored in the register

endmodule