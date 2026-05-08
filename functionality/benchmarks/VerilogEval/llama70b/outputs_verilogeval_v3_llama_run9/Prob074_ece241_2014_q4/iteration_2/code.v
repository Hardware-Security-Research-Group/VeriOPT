// Step 1: Define the module and its interface
module TopModule(
    input clk, 
    input x, 
    input rst_n, // Added reset input port
    output z
);

// Step 2: Define the internal signals and variables
reg xor_out, and_out, or_out;
reg xor_ff_out, and_ff_out, or_ff_out;

// Step 3: Implement the XOR gate
// Define the XOR gate with two inputs: x and the corresponding flip-flop's output
assign xor_out = x ^ xor_ff_out;

// Step 4: Implement the AND gate
// Define the AND gate with two inputs: x and the corresponding flip-flop's complemented output
assign and_out = x & ~and_ff_out;

// Step 5: Implement the OR gate
// Define the OR gate with two inputs: x and the corresponding flip-flop's complemented output
assign or_out = x | ~or_ff_out;

// Step 6: Implement the D flip-flops
// Define three D flip-flops with the XOR, AND, and OR gate outputs as inputs
// Fix: Initialize the flip-flops to zero using a reset signal
always @(posedge clk or negedge rst_n) begin
    // Fix: Initialize the flip-flops to zero when reset is low
    if (~rst_n) begin
        xor_ff_out <= 1'b0;
        and_ff_out <= 1'b0;
        or_ff_out <= 1'b0;
    end else begin
        // Assign the output of each flip-flop to an internal signal
        xor_ff_out <= xor_out;
        and_ff_out <= and_out;
        or_ff_out <= or_out;
    end
end

// Step 7: Implement the NOR gate
// Define the NOR gate with three inputs: the outputs of the three flip-flops
assign z = ~(xor_ff_out | and_ff_out | or_ff_out);

// Fix: Added comment to indicate that the reset signal is handled correctly
// The reset signal is used to initialize the flip-flops to zero when it is low

endmodule