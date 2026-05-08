module ModuleA (
    input x,
    input y,
    output z
);
    // Implementation of z = (x ^ y) & x
    assign z = (x ^ y) & x;
endmodule

module ModuleB (
    input x,
    input y,
    output reg z
);
    // Implementation based on the simulation waveform provided
    always @(*) begin
        case ({x, y})
            2'b00: z = 1;  // For time 0ns to 20ns, 55ns
            2'b01: z = 0;  // For time 35ns, 40ns, 60ns to 85ns
            2'b10: z = 0;  // For time 25ns, 30ns, 90ns
            2'b11: z = 1;  // For time 45ns, 50ns, 70ns
            default: z = 0; // Default case
        endcase
    end
endmodule

module TopModule (
    input x,
    input y,
    output z
);
    wire A1_output, A2_output;
    wire B1_output, B2_output;
    wire OR_output, AND_output;

    // Step 4: Instantiate two ModuleA and two ModuleB
    ModuleA A1 (
        .x(x),
        .y(y),
        .z(A1_output)
    );

    ModuleA A2 (
        .x(x),
        .y(y),
        .z(A2_output)
    );

    ModuleB B1 (
        .x(x),
        .y(y),
        .z(B1_output)
    );

    ModuleB B2 (
        .x(x),
        .y(y),
        .z(B2_output)
    );

    // Step 5: Connect outputs of A1 and B1 to OR gate
    assign OR_output = A1_output | B1_output;

    // Step 5: Connect outputs of A2 and B2 to AND gate
    assign AND_output = A2_output & B2_output;

    // Step 6: Connect OR and AND outputs to XOR gate
    assign z = OR_output ^ AND_output;
endmodule