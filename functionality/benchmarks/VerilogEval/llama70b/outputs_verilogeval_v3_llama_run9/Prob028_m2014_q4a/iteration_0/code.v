// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input  d, // input port 'd' of 1-bit width
    input  ena, // input port 'ena' of 1-bit width
    output reg q // output port 'q' of 1-bit width
);

// Step 2: Implement the D latch logic using an always block
// The always block should be sensitive to the positive edge of the 'ena' signal and the 'd' signal
always @(posedge ena or negedge ena) begin
    // Step 3: Write the Verilog code for the always block
    // When 'ena' is high, the output 'q' should be assigned the value of 'd'
    if (ena) begin
        q <= d; // Use a non-blocking assignment (<=) to assign the value of 'd' to 'q'
    end
    // When 'ena' is low, the output 'q' should retain its previous value
    // No need to do anything here, q will retain its previous value
end

// Step 4: Ensure the module is named 'TopModule' and the ports are correctly declared
// The module name is 'TopModule' as specified in the problem statement
// The input and output ports are declared with the correct widths and directions

endmodule