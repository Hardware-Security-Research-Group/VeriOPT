// step1: Declare the module name as "TopModule" with the specified input and output ports.
module TopModule(
    input in, // step2: The module has one input port "in" which is 1-bit wide.
    output out // step2: The module has one output port "out" which is 1-bit wide.
);

// step3: Since the module should behave like a wire, we can simply assign the input "in" to the output "out".
// step4: No additional logic or registers are required in this module.
// step5: We can use a simple assign statement to connect the input "in" to the output "out".
assign out = in; // step5: This is the implementation of the wire-like behavior

endmodule