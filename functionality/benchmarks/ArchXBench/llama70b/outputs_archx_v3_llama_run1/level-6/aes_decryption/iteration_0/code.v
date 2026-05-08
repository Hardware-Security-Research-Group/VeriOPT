// Step 1: Define the AES-128 Decryption Algorithm
// Define the parameters for the AES-128 decryption algorithm
parameter PIPELINED      = 1;
parameter UNROLL         = 1;
parameter INLINE_KEY_EXP = 1;

// Step 2-6: Design the Inverse SubBytes, Inverse ShiftRows, Inverse MixColumns, AddRoundKey, and Inverse Key Expansion Modules
// Define the helper modules for the inverse transformations
module inv_sub_bytes #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    output [WIDTH-1:0] data_out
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
    output [WIDTH-1:0] data_out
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
    output [WIDTH-1:0] data_out
);
    // Implementation of the inverse MixColumns transformation
    always @(*) begin
        // Multiply the columns by the inverse matrix
        data_out = data_in ^ (data_in << 1) ^ (data_in << 2) ^ (data_in << 3);
    end
endmodule

module add_round_key #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    input  [WIDTH-1:0] round_key,
    output [WIDTH-1:0] data_out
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
    output [WIDTH-1:0] round_key
);
    // Implementation of the inverse key expansion algorithm
    always @(*) begin
        // Generate the round key
        round_key = key_in;
    end
endmodule

// Step 7: Design the Pipeline Stages
// Define the pipeline stages for the AES-128 decryption algorithm
module aes_pipeline_stage #(
    parameter WIDTH = 8
) (
    input  [WIDTH-1:0] data_in,
    input  [WIDTH-1:0] round_key,
    output [WIDTH-1:0] data_out
);
    // Implementation of a pipeline stage for the AES-128 decryption algorithm
    wire [WIDTH-1:0] inv_sub_bytes_out;
    wire [WIDTH-1:0] inv_shift_rows_out;
    wire [WIDTH-1:0] inv_mix_columns_out;
    wire [WIDTH-1:0] add_round_key_out;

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

// Step 8: Implement the Handshake Protocol
// Define the handshake protocol for the input and output interfaces
module handshake_protocol #(
    parameter WIDTH = 8
) (
    input  clk,
    input  rst,
    input  start,
    input  valid_in,
    output valid_out,
    output done
);
    // Implementation of the handshake protocol
    reg valid_out_reg;
    reg done_reg;

    always @(*) begin
        if (start) begin
            valid_out_reg = valid_in;
            done_reg = 1'b0;
        end else if (valid_in) begin
            valid_out_reg = 1'b1;
            done_reg = 1'b1;
        end else begin
            valid_out_reg = 1'b0;
            done_reg = 1'b0;
        end
    end

    assign valid_out = valid_out_reg;
    assign done = done_reg;
endmodule

// Step 9: Implement the Control Logic
// Define the control logic for the pipeline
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

// Step 10: Integrate the Modules
// Define the top-level module for the AES-128 decryption pipeline accelerator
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
    wire [127:0] inv_sub_bytes_out;
    wire [127:0] inv_shift_rows_out;
    wire [127:0] inv_mix_columns_out;
    wire [127:0] add_round_key_out;
    wire [127:0] round_key;

    inv_key_expansion #(.WIDTH(128)) inv_key_expansion_inst (
        .key_in  (key_in),
        .round_key(round_key)
    );

    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst (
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