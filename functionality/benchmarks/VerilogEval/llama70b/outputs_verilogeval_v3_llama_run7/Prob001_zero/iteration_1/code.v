// step1: Declare the module TopModule with the specified interface
// The module should have an output port named "zero" which is one bit wide
module TopModule(
    output reg zero
);

// step2: Assign a constant value to the output port "zero"
// Since the output should always be LOW, assign the value 0 to the output port "zero"
// Fix: Added an always block to assign the value to zero
// This ensures that the output is always assigned a value, even if the initial block is not executed
always @(*) begin
    // Fix: Assign the value 0 to the output port "zero" inside the always block
    zero = 1'b0; // This will always set the output to 0
end

endmodule