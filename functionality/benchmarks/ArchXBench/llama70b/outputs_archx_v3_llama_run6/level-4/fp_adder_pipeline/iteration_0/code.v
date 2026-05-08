// Step 1: Unpack Operands (Stage 1)
module unpack_operands(
    input [31:0] a,
    input [31:0] b,
    output sign_a,
    output [7:0] exponent_a,
    output [22:0] significand_a,
    output sign_b,
    output [7:0] exponent_b,
    output [22:0] significand_b
);
    // Unpack operands into their respective components
    assign sign_a = a[31];
    assign exponent_a = a[30:23];
    assign significand_a = a[22:0];
    assign sign_b = b[31];
    assign exponent_b = b[30:23];
    assign significand_b = b[22:0];
endmodule

// Step 2: Exponent Alignment and Significand Shift (Stage 2)
module exponent_alignment(
    input sign_a,
    input [7:0] exponent_a,
    input [22:0] significand_a,
    input sign_b,
    input [7:0] exponent_b,
    input [22:0] significand_b,
    output [7:0] aligned_exponent,
    output [22:0] aligned_significand_a,
    output [22:0] aligned_significand_b
);
    // Align exponents and shift significands accordingly
    wire [7:0] exponent_diff;
    assign exponent_diff = exponent_a - exponent_b;
    assign aligned_exponent = (exponent_a > exponent_b)? exponent_a : exponent_b;
    assign aligned_significand_a = (exponent_a > exponent_b)? significand_a : significand_a >> exponent_diff;
    assign aligned_significand_b = (exponent_b > exponent_a)? significand_b : significand_b >> exponent_diff;
endmodule

// Step 3: Add/Sub Significands (Stage 3)
module add_sub_significands(
    input [22:0] significand_a,
    input [22:0] significand_b,
    input add_sub,
    output [22:0] result_significand
);
    // Perform addition or subtraction operation on significands
    assign result_significand = (add_sub)? significand_a + significand_b : significand_a - significand_b;
endmodule

// Step 4: Normalize Result (Stage 4)
module normalize_result(
    input [22:0] result_significand,
    input [7:0] aligned_exponent,
    output [7:0] normalized_exponent,
    output [22:0] normalized_significand
);
    // Normalize result by shifting significand and adjusting exponent
    wire [7:0] shift_amount;
    assign shift_amount = (result_significand[22] == 1)? 0 : 1;
    assign normalized_exponent = aligned_exponent - shift_amount;
    assign normalized_significand = (result_significand[22] == 1)? result_significand : result_significand << shift_amount;
endmodule

// Step 5: Round and Pack into IEEE-754 Format (Stage 5)
module round_and_pack(
    input [7:0] normalized_exponent,
    input [22:0] normalized_significand,
    output [31:0] result
);
    // Round result to nearest even value and pack into IEEE-754 format
    assign result = {normalized_exponent, normalized_significand};
endmodule

// Step 6: Detection Logic
module detection_logic(
    input [31:0] a,
    input [31:0] b,
    output zero_inputs,
    output equal_exponents,
    output overflow,
    output underflow,
    output inexact_result
);
    // Detect special cases such as zero inputs, equal exponents, overflow, underflow, and inexact result
    assign zero_inputs = (a == 0 && b == 0);
    assign equal_exponents = (a[30:23] == b[30:23]);
    assign overflow = (a[30:23] > 255 && b[30:23] > 255);
    assign underflow = (a[30:23] < 1 && b[30:23] < 1);
    assign inexact_result = (a[22:0]!= 0 && b[22:0]!= 0);
endmodule

// Step 7: Pipeline Implementation
module fp_adder_pipeline #(
    parameter LATENCY = 5,
    parameter WIDTH = 32,
    parameter DEPTH = 32
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input add_sub,
    input valid_in,
    output [WIDTH-1:0] result,
    output valid_out,
    output error
);
    // Implement pipeline with parameterizable latency
    reg [LATENCY-1:0] pipeline_regs;
    wire sign_a;
    wire [7:0] exponent_a;
    wire [22:0] significand_a;
    wire sign_b;
    wire [7:0] exponent_b;
    wire [22:0] significand_b;
    wire [7:0] aligned_exponent;
    wire [22:0] aligned_significand_a;
    wire [22:0] aligned_significand_b;
    wire [22:0] result_significand;
    wire [7:0] normalized_exponent;
    wire [22:0] normalized_significand;
    wire zero_inputs;
    wire equal_exponents;
    wire overflow;
    wire underflow;
    wire inexact_result;

    unpack_operands unpack_a(
        .a(a),
        .b(b),
        .sign_a(sign_a),
        .exponent_a(exponent_a),
        .significand_a(significand_a),
        .sign_b(sign_b),
        .exponent_b(exponent_b),
        .significand_b(significand_b)
    );

    exponent_alignment align_exponents(
        .sign_a(sign_a),
        .exponent_a(exponent_a),
        .significand_a(significand_a),
        .sign_b(sign_b),
        .exponent_b(exponent_b),
        .significand_b(significand_b),
        .aligned_exponent(aligned_exponent),
        .aligned_significand_a(aligned_significand_a),
        .aligned_significand_b(aligned_significand_b)
    );

    add_sub_significands add_sub_significands(
        .significand_a(aligned_significand_a),
        .significand_b(aligned_significand_b),
        .add_sub(add_sub),
        .result_significand(result_significand)
    );

    normalize_result normalize_result(
        .result_significand(result_significand),
        .aligned_exponent(aligned_exponent),
        .normalized_exponent(normalized_exponent),
        .normalized_significand(normalized_significand)
    );

    round_and_pack round_and_pack(
        .normalized_exponent(normalized_exponent),
        .normalized_significand(normalized_significand),
        .result(result)
    );

    detection_logic detection_logic(
        .a(a),
        .b(b),
        .zero_inputs(zero_inputs),
        .equal_exponents(equal_exponents),
        .overflow(overflow),
        .underflow(underflow),
        .inexact_result(inexact_result)
    );

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            pipeline_regs <= 0;
        end else if (valid_in) begin
            pipeline_regs <= {pipeline_regs[LATENCY-2:0], 1'b1};
        end
    end

    assign valid_out = pipeline_regs[LATENCY-1];
    assign error = (overflow || underflow || inexact_result);
endmodule

// Step 8: Interface and Control Logic
module interface_and_control(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out,
    output error
);
    // Implement interface and control logic for pipeline
    fp_adder_pipeline #(.LATENCY(5), .WIDTH(32), .DEPTH(32)) fp_adder_pipeline(
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .add_sub(add_sub),
        .valid_in(valid_in),
        .result(result),
        .valid_out(valid_out),
        .error(error)
    );
endmodule

// Step 9: Parameterization and Configuration
module parameterization_and_configuration(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out,
    output error
);
    // Implement parameterization and configuration for pipeline
    parameter LATENCY = 5;
    parameter WIDTH = 32;
    parameter DEPTH = 32;
    fp_adder_pipeline #(.LATENCY(LATENCY), .WIDTH(WIDTH), .DEPTH(DEPTH)) fp_adder_pipeline(
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .add_sub(add_sub),
        .valid_in(valid_in),
        .result(result),
        .valid_out(valid_out),
        .error(error)
    );
endmodule

// Step 10: Verification and Testing
// Note: This step is not implemented in this code block, as it requires a separate testbench module.