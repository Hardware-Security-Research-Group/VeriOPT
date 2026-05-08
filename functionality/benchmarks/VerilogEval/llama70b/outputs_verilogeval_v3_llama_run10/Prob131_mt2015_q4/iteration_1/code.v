// Define Module_A outside of TopModule
module Module_A(
    input x,
    input y,
    output z
);
    // Implement the boolean function z = (x^y) & x
    assign z = (x ^ y) & x;
endmodule

// Define Module_B outside of TopModule
module Module_B(
    input x,
    input y,
    output reg z
);
    // Implement the simulation waveform
    always @(x or y) begin
        case ({x, y})
            2'b00: z = 1'b1;
            2'b01: z = 1'b0;
            2'b10: z = 1'b0;
            2'b11: z = 1'b1;
        endcase
    end
endmodule

// Define TopModule
module TopModule(
    input x,
    input y,
    output z
);
    // Instantiate Module_A and Module_B outside of TopModule
    wire A1_z, A2_z, B1_z, B2_z;

    // Fix: Define Module_A and Module_B at the top level and instantiate them here
    Module_A A1(
        .x(x),
        .y(y),
        .z(A1_z)
    );
    Module_A A2(
        .x(x),
        .y(y),
        .z(A2_z)
    );
    Module_B B1(
        .x(x),
        .y(y),
        .z(B1_z)
    );
    Module_B B2(
        .x(x),
        .y(y),
        .z(B2_z)
    );

    // Connect submodule outputs to logic gates
    wire or_out;
    assign or_out = A1_z | B1_z;

    wire and_out;
    assign and_out = A2_z & B2_z;

    // Connect logic gates to XOR gate
    assign z = or_out ^ and_out;

endmodule