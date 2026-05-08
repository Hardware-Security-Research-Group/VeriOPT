// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input rst_n, // Added reset signal
    input x,
    output z
);

// Step 2: Declare the Internal Signals and Registers
reg xor_out, and_out, or_out;
reg xor_ff, and_ff, or_ff;
reg xor_ff_out, and_ff_out, or_ff_out;

// Step 3: Implement the XOR Gate
// Using the ^ operator to implement the XOR gate with x and xor_ff_out as inputs
wire xor_gate_out;
assign xor_gate_out = x ^ xor_ff_out;
assign xor_out = xor_gate_out;

// Step 4: Implement the AND Gate
// Using the & operator to implement the AND gate with x and the complement of and_ff_out as inputs
wire and_gate_out;
assign and_gate_out = x & ~and_ff_out;
assign and_out = and_gate_out;

// Step 5: Implement the OR Gate
// Using the | operator to implement the OR gate with x and the complement of or_ff_out as inputs
wire or_gate_out;
assign or_gate_out = x | ~or_ff_out;
assign or_out = or_gate_out;

// Step 6: Implement the D Flip-Flops
// Using the always block to implement the D flip-flops with clk as the clock signal
// and rst_n as the reset signal
always @(posedge clk or negedge rst_n) begin
    // Added reset logic to the D flip-flops
    if (!rst_n) begin // Reset condition
        xor_ff <= 1'b0; // Reset xor_ff to 0
        and_ff <= 1'b0; // Reset and_ff to 0
        or_ff <= 1'b0; // Reset or_ff to 0
        xor_ff_out <= 1'b0; // Reset xor_ff_out to 0
        and_ff_out <= 1'b0; // Reset and_ff_out to 0
        or_ff_out <= 1'b0; // Reset or_ff_out to 0
    end else begin
        // Assign the outputs of the XOR, AND, and OR gates to the inputs of the D flip-flops
        xor_ff <= xor_out;
        and_ff <= and_out;
        or_ff <= or_out;
        // Assign the outputs of the D flip-flops to xor_ff_out, and_ff_out, and or_ff_out
        xor_ff_out <= xor_ff;
        and_ff_out <= and_ff;
        or_ff_out <= or_ff;
    end
end

// Step 7: Implement the NOR Gate
// Using the ~ and & operators to implement the NOR gate with xor_ff_out, and_ff_out, and or_ff_out as inputs
assign z = ~(xor_ff_out | and_ff_out | or_ff_out);

// Initial block to reset the D flip-flops
initial begin
    // Reset the D flip-flops to 0 at the beginning of the simulation
    #1;
    rst_n = 1'b0;
    #1;
    rst_n = 1'b1;
end

endmodule