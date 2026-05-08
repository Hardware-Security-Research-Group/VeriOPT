// Step 1: Unpack Operands (Stage 1)
module unpack_operands(
    input [31:0] a,
    input [31:0] b,
    output [1:0] a_sign,
    output [7:0] a_exponent,
    output [22:0] a_significand,
    output [1:0] b_sign,
    output [7:0] b_exponent,
    output [22:0] b_significand
);
    assign a_sign = a[31:31];
    assign a_exponent = a[30:23];
    assign a_significand = a[22:0];
    assign b_sign = b[31:31];
    assign b_exponent = b[30:23];
    assign b_significand = b[22:0];
endmodule

// Step 2: Exponent Alignment and Significand Shift (Stage 2)
module align_exponents(
    input [7:0] a_exponent,
    input [7:0] b_exponent,
    input [22:0] a_significand,
    input [22:0] b_significand,
    output [7:0] aligned_a_exponent,
    output [7:0] aligned_b_exponent,
    output [22:0] aligned_a_significand,
    output [22:0] aligned_b_significand
);
    wire [8:0] diff;
    assign diff = a_exponent - b_exponent;
    assign aligned_a_exponent = a_exponent;
    assign aligned_b_exponent = b_exponent;
    assign aligned_a_significand = a_significand;
    assign aligned_b_significand = (diff < 0) ? (b_significand >> -diff) : (b_significand << diff);
endmodule

// Step 3: Add/Sub Significands (Stage 3)
module add_sub_significands(
    input [1:0] a_sign,
    input [1:0] b_sign,
    input [22:0] aligned_a_significand,
    input [22:0] aligned_b_significand,
    input add_sub,
    output [22:0] result_significand
);
    wire [23:0] temp;
    assign temp = (add_sub == 1'b0) ? (aligned_a_significand + aligned_b_significand) : (aligned_a_significand - aligned_b_significand);
    assign result_significand = temp[22:0];
endmodule

// Step 4: Normalize Result (Stage 4)
module normalize_result(
    input [22:0] result_significand,
    input [7:0] aligned_a_exponent,
    output [7:0] normalized_exponent,
    output [22:0] normalized_significand
);
    wire [7:0] shift;
    assign shift = 8'd23 - result_significand[22:22];
    assign normalized_exponent = aligned_a_exponent - shift;
    assign normalized_significand = (shift < 23) ? (result_significand >> shift) : (result_significand << (23 - shift));
endmodule

// Step 5: Round and Pack (Stage 5)
module round_and_pack(
    input [22:0] normalized_significand,
    input [7:0] normalized_exponent,
    input [1:0] a_sign,
    output [31:0] result
);
    wire [22:0] rounded_significand;
    assign rounded_significand = (normalized_significand[0] == 1'b1) ? (normalized_significand + 1) : normalized_significand;
    assign result = {a_sign, normalized_exponent, rounded_significand};
endmodule

// Step 6: Pipeline Control and Valid Signal Generation
module pipeline_control(
    input clk,
    input rst,
    input valid_in,
    output valid_out
);
    reg [4:0] valid;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid <= 5'b0;
        end else begin
            valid <= {valid[3:0], valid_in};
        end
    end
    assign valid_out = valid[4];
endmodule

// Step 7: Special Case Handling
module special_case_handling(
    input [31:0] a,
    input [31:0] b,
    output [1:0] special_case
);
    assign special_case = (a[31:31] == 1'b1 && b[31:31] == 1'b1) ? 2'b01 : (a[31:31] == 1'b0 && b[31:31] == 1'b0) ? 2'b10 : 2'b00;
endmodule

// Top-level module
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
    wire [1:0] a_sign, b_sign;
    wire [7:0] a_exponent, b_exponent;
    wire [22:0] a_significand, b_significand;
    wire [7:0] aligned_a_exponent, aligned_b_exponent;
    wire [22:0] aligned_a_significand, aligned_b_significand;
    wire [22:0] result_significand;
    wire [7:0] normalized_exponent;
    wire [22:0] normalized_significand;
    wire [1:0] special_case;
    
    unpack_operands uo(
        .a(a),
        .b(b),
        .a_sign(a_sign),
        .a_exponent(a_exponent),
        .a_significand(a_significand),
        .b_sign(b_sign),
        .b_exponent(b_exponent),
        .b_significand(b_significand)
    );
    
    align_exponents ae(
        .a_exponent(a_exponent),
        .b_exponent(b_exponent),
        .a_significand(a_significand),
        .b_significand(b_significand),
        .aligned_a_exponent(aligned_a_exponent),
        .aligned_b_exponent(aligned_b_exponent),
        .aligned_a_significand(aligned_a_significand),
        .aligned_b_significand(aligned_b_significand)
    );
    
    add_sub_significands ass(
        .a_sign(a_sign),
        .b_sign(b_sign),
        .aligned_a_significand(aligned_a_significand),
        .aligned_b_significand(aligned_b_significand),
        .add_sub(add_sub),
        .result_significand(result_significand)
    );
    
    normalize_result nr(
        .result_significand(result_significand),
        .aligned_a_exponent(aligned_a_exponent),
        .normalized_exponent(normalized_exponent),
        .normalized_significand(normalized_significand)
    );
    
    round_and_pack rap(
        .normalized_significand(normalized_significand),
        .normalized_exponent(normalized_exponent),
        .a_sign(a_sign),
        .result(result)
    );
    
    pipeline_control pc(
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .valid_out(valid_out)
    );
    
    special_case_handling sch(
        .a(a),
        .b(b),
        .special_case(special_case)
    );
endmodule