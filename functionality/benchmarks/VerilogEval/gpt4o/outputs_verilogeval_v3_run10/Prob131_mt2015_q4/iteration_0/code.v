// Submodule A: Implements z = (x ^ y) & x
module A (
    input wire x,
    input wire y,
    output wire z
);
    // Step 2: Implement Logic for A
    assign z = (x ^ y) & x;
endmodule

// Submodule B: Implements behavior based on simulation waveform
module B (
    input wire x,
    input wire y,
    output reg z
);
    // Step 2: Implement Logic for B
    always @(*) begin
        if (x == 0 && y == 0) begin
            z = 1;
        end else if (x == 1 && y == 1) begin
            z = 1;
        end else begin
            z = 0;
        end
    end
endmodule

// Top-Level Module
module TopModule (
    input wire x,
    input wire y,
    output wire z
);
    // Step 3: Instantiate Submodules
    wire a1_out, a2_out, b1_out, b2_out;

    // Instance of Module A
    A a1 (
        .x(x),
        .y(y),
        .z(a1_out)
    );

    // Instance of Module B
    B b1 (
        .x(x),
        .y(y),
        .z(b1_out)
    );

    // Instance of Module A
    A a2 (
        .x(x),
        .y(y),
        .z(a2_out)
    );

    // Instance of Module B
    B b2 (
        .x(x),
        .y(y),
        .z(b2_out)
    );

    // Step 4: Combine Outputs Using Logic Gates
    wire or_out, and_out;

    // OR gate for first A and B outputs
    assign or_out = a1_out | b1_out;

    // AND gate for second A and B outputs
    assign and_out = a2_out & b2_out;

    // XOR gate for OR and AND outputs to produce final output z
    assign z = or_out ^ and_out;
endmodule