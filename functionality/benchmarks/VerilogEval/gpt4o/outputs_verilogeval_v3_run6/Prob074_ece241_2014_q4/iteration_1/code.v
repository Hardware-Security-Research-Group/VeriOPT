module TopModule (
    input clk,
    input x,
    output z
);

    // Declare Internal Registers and Wires
    reg dff_xor, dff_and, dff_or;  // Registers for D flip-flops
    wire xor_out, and_out, or_out, nor_out;  // Wires for gate outputs

    // Fix: Add an asynchronous reset to initialize flip-flops to zero
    initial begin
        dff_xor = 1'b0;
        dff_and = 1'b0;
        dff_or = 1'b0;
    end

    // Implement XOR Gate and D Flip-Flop Logic
    assign xor_out = x ^ dff_xor;  // XOR gate logic
    always @(posedge clk) begin
        dff_xor <= xor_out;  // D flip-flop for XOR gate
    end

    // Implement AND Gate and D Flip-Flop Logic
    assign and_out = x & ~dff_and;  // AND gate logic with complemented flip-flop output
    always @(posedge clk) begin
        dff_and <= and_out;  // D flip-flop for AND gate
    end

    // Implement OR Gate and D Flip-Flop Logic
    assign or_out = x | ~dff_or;  // OR gate logic with complemented flip-flop output
    always @(posedge clk) begin
        dff_or <= or_out;  // D flip-flop for OR gate
    end

    // Implement Three-Input NOR Gate
    assign nor_out = ~(dff_xor | dff_and | dff_or);  // NOR gate logic

    // Assign Output
    assign z = nor_out;  // Output assignment

endmodule