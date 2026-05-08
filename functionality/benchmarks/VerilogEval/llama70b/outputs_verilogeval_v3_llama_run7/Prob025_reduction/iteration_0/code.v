// step1: Declare the module TopModule with the input port "in" (8 bits) and the output port "parity" (1 bit).
module TopModule(
    input [7:0] in, // input port "in" (8 bits)
    output parity // output port "parity" (1 bit)
);

// step2: Initialize the parity signal to 0.
reg parity_init; // initialize parity signal to 0
initial parity_init = 1'b0; // initialize parity signal to 0

// step3: Compute the parity bit by XORing all 8 data bits of the input "in".
// This can be done using a single XOR operation or by using a loop to XOR each bit individually.
// Here, we use a single XOR operation.
wire parity_temp; // temporary wire to hold the parity result
assign parity_temp = ^in; // XOR all 8 bits of the input "in"

// step4: Assign the computed parity bit to the output parity signal.
assign parity = parity_temp; // assign the computed parity bit to the output parity signal

endmodule