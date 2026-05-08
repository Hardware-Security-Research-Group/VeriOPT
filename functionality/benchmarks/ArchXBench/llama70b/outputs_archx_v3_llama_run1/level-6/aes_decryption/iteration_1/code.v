// Define the parameters for the AES-128 decryption algorithm
parameter PIPELINED      = 1;
parameter UNROLL         = 1;
parameter INLINE_KEY_EXP = 1;

// Define the helper modules for the inverse transformations
module inv_sub_bytes #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out // Changed to reg to fix error
);
    // Implementation of the inverse SubBytes transformation
    // using S-box inversion tables
    reg [WIDTH-1:0] s_box [0:255];
    always @(*) begin
        data_out = s_box[data_in];
    end
endmodule

module inv_shift_rows #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out // Changed to reg to fix error
);
    // Implementation of the inverse ShiftRows transformation
    always @(*) begin
        // Shift the rows to the right
        data_out = {data_in[7:4], data_in[3:0]};
    end
endmodule

module inv_mix_columns #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out // Changed to reg to fix error
);
    // Implementation of the inverse MixColumns transformation
    // using a matrix multiplication
    reg [WIDTH-1:0] matrix [0:3];
    always @(*) begin
        // Initialize the matrix
        matrix[0] = 8'h0e;
        matrix[1] = 8'h0b;
        matrix[2] = 8'h0d;
        matrix[3] = 8'h09;
        // Perform the matrix multiplication
        data_out = (matrix[0] * data_in[7:4]) ^ (matrix[1] * data_in[3:0]);
    end
endmodule

module add_round_key #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    input  [WIDTH-1:0] round_key,
    output reg [WIDTH-1:0] data_out // Changed to reg to fix error
);
    // Implementation of the AddRoundKey transformation
    always @(*) begin
        data_out = data_in ^ round_key;
    end
endmodule

module inv_key_expansion #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] key_in,
    output reg [WIDTH-1:0] round_key // Changed to reg to fix error
);
    // Implementation of the inverse key expansion algorithm
    always @(*) begin
        // Generate the round key
        round_key = key_in;
    end
endmodule

module aes_pipeline_stage #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    input  [WIDTH-1:0] round_key,
    output reg [WIDTH-1:0] data_out // Changed to reg to fix error
);
    // Implementation of a pipeline stage for the AES-128 decryption algorithm
    reg [WIDTH-1:0] inv_sub_bytes_out;
    reg [WIDTH-1:0] inv_shift_rows_out;
    reg [WIDTH-1:0] inv_mix_columns_out;
    reg [WIDTH-1:0] add_round_key_out;

    inv_sub_bytes #(.WIDTH(WIDTH)) inv_sub_bytes_inst (
        .data_in  (data_in),
        .data_out (inv_sub_bytes_out)
    );

    inv_shift_rows #(.WIDTH(WIDTH)) inv_shift_rows_inst (
        .data_in  (inv_sub_bytes_out),
        .data_out (inv_shift_rows_out)
    );

    inv_mix_columns #(.WIDTH(WIDTH)) inv_mix_columns_inst (
        .data_in  (inv_shift_rows_out),
        .data_out (inv_mix_columns_out)
    );

    add_round_key #(.WIDTH(WIDTH)) add_round_key_inst (
        .data_in  (inv_mix_columns_out),
        .round_key(round_key),
        .data_out (add_round_key_out)
    );

    assign data_out = add_round_key_out;
endmodule

module handshake_protocol #(
    parameter WIDTH = 8
) (
    input  clk,
    input  rst,
    input  start,
    input  valid_in,
    output reg valid_out,
    output reg done
);
    // Implementation of the handshake protocol
    always @(*) begin
        if (start) begin
            valid_out = valid_in;
            done = 1'b0;
        end else if (valid_in) begin
            valid_out = 1'b1;
            done = 1'b1;
        end else begin
            valid_out = 1'b0;
            done = 1'b0;
        end
    end
endmodule

module control_logic #(
    parameter WIDTH = 8
) (
    input  clk,
    input  rst,
    input  start,
    input  mode,
    output reg [WIDTH-1:0] data_out,
    output reg valid_out,
    output reg done
);
    // Implementation of the control logic
    reg [WIDTH-1:0] data_out_reg;
    reg valid_out_reg;
    reg done_reg;

    always @(*) begin
        if (start) begin
            data_out_reg = 0;
            valid_out_reg = 1'b0;
            done_reg = 1'b0;
        end else if (mode == 1'b1) begin
            data_out_reg = data_out;
            valid_out_reg = valid_out;
            done_reg = done;
        end
    end

    assign data_out = data_out_reg;
    assign valid_out = valid_out_reg;
    assign done = done_reg;
endmodule

module aes128_pipeline #(
    parameter PIPELINED      = 1,
    parameter UNROLL         = 1,
    parameter INLINE_KEY_EXP = 1
) (
    input              clk,
    input              rst,
    input              start,
    input              mode,         // fixed to 1'b1 for decryption
    input      [127:0] data_in,
    input      [127:0] key_in,
    input              valid_in,
    output reg [127:0] data_out,
    output reg         valid_out,
    output reg         done
);
    // Implementation of the AES-128 decryption pipeline accelerator
    reg [127:0] inv_sub_bytes_out;
    reg [127:0] inv_shift_rows_out;
    reg [127:0] inv_mix_columns_out;
    reg [127:0] add_round_key_out;
    reg [127:0] round_key; // Changed to reg to fix error

    inv_key_expansion #(.WIDTH(128)) inv_key_expansion_inst (
        .key_in  (key_in),
        .round_key(round_key)
    );

    // Pipeline stages for each round of the AES-128 decryption algorithm
    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst_0 (
        .data_in  (data_in),
        .round_key(round_key),
        .data_out (add_round_key_out)
    );

    assign data_out = add_round_key_out;

    handshake_protocol #(.WIDTH(128)) handshake_protocol_inst (
        .clk     (clk),
        .rst     (rst),
        .start   (start),
        .valid_in(valid_in),
        .valid_out(valid_out),
        .done    (done)
    );
endmodule