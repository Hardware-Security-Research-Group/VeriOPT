// module TopModule starts here
module TopModule(
    input [99:0] a,  // 100-bit input signal
    input [99:0] b,  // 100-bit input signal
    input sel,       // 1-bit select signal
    // Fix: Declare output port 'out' as reg instead of wire
    output reg [99:0] out // 100-bit output signal
);

// step1: Declare the module TopModule with the input and output ports
// (Already done in the module declaration above)

// step2: Implement the multiplexer logic using a conditional statement
always @(*) begin
    // step2: Use a conditional statement to select between inputs a and b based on the value of the sel signal
    if (sel == 0) begin
        // Select input a when sel is 0
        out = a; // step3: Assign the selected input (either a or b) to the output signal out
    end else begin
        // Select input b when sel is 1
        out = b; // step3: Assign the selected input (either a or b) to the output signal out
    end
end

// Fix: No additional changes needed, as the output port 'out' is now correctly declared as reg

endmodule