module TopModule(
    output zero
);
// step1: Declare the module TopModule with the specified interface
//         This step is accomplished in the module declaration above

// step2: Assign a constant value of 0 to the output port "zero"
//         This step is to ensure the output port "zero" always outputs a LOW signal
assign zero = 1'b0; // always output a LOW signal

endmodule