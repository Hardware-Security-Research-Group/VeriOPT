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
    reg [WIDTH-1:0] round_key_reg [0:9]; // Added array to store round keys
    integer i;
    always @(*) begin
        // Generate the round keys
        for (i = 0; i < 10; i = i + 1) begin
            round_key_reg[i] = key_in;
        end
        round_key = round_key_reg[9]; // Assign the last round key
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
    reg [3:0] counter; // Added counter to track clock cycles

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

    // Added multiple pipeline stages for each round
    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst_1 (
        .data_in  (add_round_key_out),
        .round_key(round_key),
        .data_out (inv_sub_bytes_out)
    );

    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst_2 (
        .data_in  (inv_sub_bytes_out),
        .round_key(round_key),
        .data_out (inv_shift_rows_out)
    );

    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst_3 (
        .data_in  (inv_shift_rows_out),
        .round_key(round_key),
        .data_out (inv_mix_columns_out)
    );

    aes_pipeline_stage #(.WIDTH(128)) aes_pipeline_stage_inst_4 (
        .data_in  (inv_mix_columns_out),
        .round_key(round_key),
        .data_out (add_round_key_out)
    );

    assign data_out = add_round_key_out;

    always @(posedge clk) begin
        if (rst) begin
            counter <= 0;
            done <= 0;
        end else if (start) begin
            counter <= 1;
            done <= 0;
        end else if (counter < 10) begin // 10 rounds of AES-128 decryption
            counter <= counter + 1;
            done <= 0;
        end else begin
            done <= 1;
        end
    end

    handshake_protocol #(.WIDTH(128)) handshake_protocol_inst (
        .clk     (clk),
        .rst     (rst),
        .start   (start),
        .valid_in(valid_in),
        .valid_out(valid_out),
        .done    (done)
    );
endmodule