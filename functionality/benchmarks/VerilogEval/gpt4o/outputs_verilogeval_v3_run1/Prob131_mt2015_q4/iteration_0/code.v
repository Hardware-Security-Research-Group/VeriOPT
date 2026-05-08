// Submodule A: Implements the function z = (x ^ y) & x
module A (
    input wire x,
    input wire y,
    output wire z
);
    assign z = (x ^ y) & x;
endmodule

// Submodule B: Implements the behavior based on the given waveform
module B (
    input wire x,
    input wire y,
    output reg z
);
    always @(*) begin
        case ({x, y})
            2'b00: z = 1'b1;
            2'b01: z = 1'b0;
            2'b10: z = 1'b0;
            2'b11: z = 1'b1;
            default: z = 1'b0;
        endcase
    end
endmodule

// TopModule: Integrates two A submodules and two B submodules
module TopModule (
    input wire x,
    input wire y,
    output wire z
);
    // Intermediate wires to connect submodules
    wire a1_out, a2_out, b1_out, b2_out;
    wire or_out, and_out;

    // Step 1: Instantiate the first A submodule
    A a1 (
        .x(x),
        .y(y),
        .z(a1_out)
    );

    // Step 2: Instantiate the first B submodule
    B b1 (
        .x(x),
        .y(y),
        .z(b1_out)
    );

    // Step 3: Connect outputs of first A and B to OR gate
    assign or_out = a1_out | b1_out;

    // Step 4: Instantiate the second A submodule
    A a2 (
        .x(x),
        .y(y),
        .z(a2_out)
    );

    // Step 5: Instantiate the second B submodule
    B b2 (
        .x(x),
        .y(y),
        .z(b2_out)
    );

    // Step 6: Connect outputs of second A and B to AND gate
    assign and_out = a2_out & b2_out;

    // Step 7: Connect OR and AND outputs to XOR gate for final output
    assign z = or_out ^ and_out;
endmodule