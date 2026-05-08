// Step 1: Declare the module TopModule with the specified interface
// The module should have an input port 'd' of 1-bit width
// The module should have an input port 'ena' of 1-bit width
// The module should have an input port 'clk' of 1-bit width (added to synchronize the D latch)
// The module should have an output port 'q' of 1-bit width
module TopModule(
    input  clk, // input port 'clk' of 1-bit width (added to synchronize the D latch)
    input  d, // input port 'd' of 1-bit width
    input  ena, // input port 'ena' of 1-bit width
    output reg q // output port 'q' of 1-bit width
);

// FIX: Set the initial value of 'q' to a known value (0) to avoid 'x' (unknown) value
initial q = 0; // Set the initial value of 'q' to 0

// Step 2: Implement the D latch logic using a clocked always block
// The always block should be sensitive to the positive edge of the 'clk' signal
// This is to ensure that the D latch is synchronized with the clock signal
// FIX: Use the 'clk' signal to synchronize the D latch
always @(posedge clk) begin // Use the 'clk' signal to synchronize the D latch
    // Step 3: Write the Verilog code for the always block
    // When 'ena' is high, the output 'q' should be assigned the value of 'd'
    if (ena) begin
        q <= d; // Use a non-blocking assignment (<=) to assign the value of 'd' to 'q'
    end else begin
        // FIX: Retain the previous value of 'q' when 'ena' is low
        q <= q; // Retain the previous value of 'q' when 'ena' is low
    end
end

// Step 4: Ensure the module is named 'TopModule' and the ports are correctly declared
// The module name is 'TopModule' as specified in the problem statement
// The input and output ports are declared with the correct widths and directions

endmodule