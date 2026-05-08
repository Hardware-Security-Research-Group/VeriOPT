module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

// Step 1 & 2: Module and Register Declaration
// Registers `out` and `result_is_zero` declared in the module header

// Step 3: Combinational Logic for Addition/Subtraction
always @(*) begin
    // Case structure to determine operation based on `do_sub`
    case (do_sub)
        0: out = a + b; // Perform addition
        1: out = a - b; // Perform subtraction
    endcase

    // Step 4: Zero Flag Logic
    if (out == 8'b0) // Check if `out` is zero
        result_is_zero = 1; // Set zero flag to 1
    else
        result_is_zero = 0; // Set zero flag to 0 if `out` is not zero
end

// Step 6: End Module
endmodule