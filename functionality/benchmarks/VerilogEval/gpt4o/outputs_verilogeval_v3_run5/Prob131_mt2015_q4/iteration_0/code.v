// Define submodule A implementing the function z = (x ^ y) & x
module A (
    input wire x,
    input wire y,
    output wire z
);
    // Step 4: Implement Logic for Module A
    assign z = (x ^ y) & x;
endmodule

// Define submodule B that adheres to the specified waveform
module B (
    input wire x,
    input wire y,
    output reg z
);
    // Step 5: Implement Logic for Module B
    always @(*) begin
        case ({x, y})
            2'b00: z = 1;
            2'b01: z = 0;
            2'b10: z = 0;
            2'b11: z = 1;
            default: z = 0;
        endcase
    end
endmodule

// Define the top-level module: TopModule
module TopModule (
    input wire x,
    input wire y,
    output wire z
);

    // Internal wires for connecting submodules and gates
    wire a1_out, a2_out, b1_out, b2_out;
    wire or_out, and_out;

    // Step 2: Instantiate Submodules
    A A1 (
        .x(x),
        .y(y),
        .z(a1_out)
    );

    A A2 (
        .x(x),
        .y(y),
        .z(a2_out)
    );

    B B1 (
        .x(x),
        .y(y),
        .z(b1_out)
    );

    B B2 (
        .x(x),
        .y(y),
        .z(b2_out)
    );

    // Step 6: Connect Submodule Outputs to Logic Gates
    // OR gate: output of A1 and B1
    assign or_out = a1_out | b1_out;

    // AND gate: output of A2 and B2
    assign and_out = a2_out & b2_out;

    // Step 7: Connect Logic Gates to Produce Final Output
    // XOR gate: output of OR and AND gates
    assign z = or_out ^ and_out;

endmodule