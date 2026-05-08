// Step 1: Declare the module TopModule with input and output ports
// Fix: Changed the output port declaration to reg [0:0] to make it clear that it's a single-bit output
module TopModule(
    input a,  // input port a
    input b,  // input port b
    input sel,  // input port sel
    output reg [0:0] out  // output port out, declared as reg [0:0]
);

// Step 2: Implement the multiplexer logic
// Step 2.1: Use an always block to implement the combinational logic
always @(*) begin
    // Step 2.2: If sel is 0, assign a to out
    // Step 2.3: If sel is 1, assign b to out
    // Using a conditional statement to select either a or b based on sel
    if (sel == 1'b0) begin
        // Assign a to out when sel is 0
        out = a;
    end else begin
        // Assign b to out when sel is 1
        out = b;
    end
end

endmodule