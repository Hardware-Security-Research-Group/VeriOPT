// Module A implements the boolean function z = (x ^ y) & x
module ModuleA (
    input x,
    input y,
    output z
);
    assign z = (x ^ y) & x;
endmodule

// Module B mimics the behavior described by the waveform
module ModuleB (
    input x,
    input y,
    output reg z
);
    always @(*) begin
        // Simulation waveform behavior
        if (x == 0 && y == 0) z = 1;
        else if (x == 1 && y == 0) z = 0;
        else if (x == 0 && y == 1) z = 0;
        else if (x == 1 && y == 1) z = 1;
    end
endmodule

// Top-level module as per the problem statement
module TopModule (
    input x,
    input y,
    output z
);

    // Internal wires to connect submodule outputs to logic gates
    wire a1_out, a2_out, b1_out, b2_out;
    wire or_out, and_out;

    // Step 2: Instantiate submodules
    ModuleA A1 (
        .x(x),
        .y(y),
        .z(a1_out)
    );

    ModuleA A2 (
        .x(x),
        .y(y),
        .z(a2_out)
    );

    ModuleB B1 (
        .x(x),
        .y(y),
        .z(b1_out)
    );

    ModuleB B2 (
        .x(x),
        .y(y),
        .z(b2_out)
    );

    // Step 4: Connect outputs with logic gates
    // OR gate for first pair
    assign or_out = a1_out | b1_out;

    // AND gate for second pair
    assign and_out = a2_out & b2_out;

    // Step 5: Combine outputs with XOR gate
    assign z = or_out ^ and_out;

endmodule