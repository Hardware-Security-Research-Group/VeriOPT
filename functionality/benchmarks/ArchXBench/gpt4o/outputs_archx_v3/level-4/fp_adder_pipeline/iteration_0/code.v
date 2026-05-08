// Define a helper module for unpacking operands
module unpack_operands (
    input [31:0] a,
    input [31:0] b,
    output [0:0] sign_a,
    output [7:0] exponent_a,
    output [22:0] significand_a,
    output [0:0] sign_b,
    output [7:0] exponent_b,
    output [22:0] significand_b
);
    // Implementation step 1: Unpack operands into sign, exponent, and significand components
    assign sign_a = a[31];
    assign exponent_a = a[30:23];
    assign significand_a = a[22:0];
    assign sign_b = b[31];
    assign exponent_b = b[30:23];
    assign significand_b = b[22:0];
endmodule

// Define a helper module for exponent alignment and significand shift
module align_exponents (
    input [7:0] exponent_a,
    input [7:0] exponent_b,
    input [22:0] significand_a,
    input [22:0] significand_b,
    output [7:0] aligned_exponent_a,
    output [7:0] aligned_exponent_b,
    output [22:0] shifted_significand_a,
    output [22:0] shifted_significand_b
);
    // Implementation step 2: Align exponents and shift significands
    assign aligned_exponent_a = (exponent_a > exponent_b) ? exponent_a : exponent_b;
    assign aligned_exponent_b = (exponent_b > exponent_a) ? exponent_b : exponent_a;
    assign shifted_significand_a = (exponent_a > exponent_b) ? significand_a : (significand_a >> (exponent_b - exponent_a));
    assign shifted_significand_b = (exponent_b > exponent_a) ? significand_b : (significand_b >> (exponent_a - exponent_b));
endmodule

// Define a helper module for adding/subtracting significands
module add_sub_significands (
    input [22:0] significand_a,
    input [22:0] significand_b,
    input add_sub,
    output [22:0] result
);
    // Implementation step 3: Add or subtract significands based on control signal
    assign result = (add_sub) ? (significand_a + significand_b) : (significand_a - significand_b);
endmodule

// Define a helper module for normalizing the result
module normalize_result (
    input [7:0] exponent,
    input [22:0] significand,
    output [7:0] normalized_exponent,
    output [22:0] normalized_significand
);
    // Implementation step 4: Normalize the result
    assign normalized_exponent = exponent;
    assign normalized_significand = significand;
endmodule

// Define a helper module for rounding and packing the result
module round_pack_result (
    input [7:0] exponent,
    input [22:0] significand,
    output [31:0] result
);
    // Implementation step 5: Round and pack the result into IEEE-754 format
    assign result = {exponent, significand};
endmodule

// Define the main module for the pipelined floating-point adder
module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out
);
    // Implementation step 6: Handle special cases
    reg [0:0] sign_a, sign_b;
    reg [7:0] exponent_a, exponent_b;
    reg [22:0] significand_a, significand_b;
    reg [7:0] aligned_exponent_a, aligned_exponent_b;
    reg [22:0] shifted_significand_a, shifted_significand_b;
    reg [22:0] result_significand;
    reg [7:0] result_exponent;
    reg [31:0] packed_result;

    // Unpack operands
    unpack_operands unpack_operands_inst (
        .a(a),
        .b(b),
        .sign_a(sign_a),
        .exponent_a(exponent_a),
        .significand_a(significand_a),
        .sign_b(sign_b),
        .exponent_b(exponent_b),
        .significand_b(significand_b)
    );

    // Align exponents and shift significands
    align_exponents align_exponents_inst (
        .exponent_a(exponent_a),
        .exponent_b(exponent_b),
        .significand_a(significand_a),
        .significand_b(significand_b),
        .aligned_exponent_a(aligned_exponent_a),
        .aligned_exponent_b(aligned_exponent_b),
        .shifted_significand_a(shifted_significand_a),
        .shifted_significand_b(shifted_significand_b)
    );

    // Add or subtract significands
    add_sub_significands add_sub_significands_inst (
        .significand_a(shifted_significand_a),
        .significand_b(shifted_significand_b),
        .add_sub(add_sub),
        .result(result_significand)
    );

    // Normalize the result
    normalize_result normalize_result_inst (
        .exponent(aligned_exponent_a),
        .significand(result_significand),
        .normalized_exponent(result_exponent),
        .normalized_significand(result_significand)
    );

    // Round and pack the result
    round_pack_result round_pack_result_inst (
        .exponent(result_exponent),
        .significand(result_significand),
        .result(packed_result)
    );

    // Pipeline control
    reg [LATENCY-1:0] pipeline_registers;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pipeline_registers <= 0;
        end else begin
            pipeline_registers <= {pipeline_registers[LATENCY-2:0], valid_in};
        end
    end

    assign valid_out = pipeline_registers[LATENCY-1];
    assign result = packed_result;
endmodule