`timescale 1ns/1ns

// Top-level module for AES-128 Encryption Pipeline
module aes128_pipeline #(
    parameter PIPELINED      = 1,
    parameter UNROLL         = 1,
    parameter INLINE_KEY_EXP = 1
) (
    input              clk,
    input              rst,
    input              start,
    input              mode,         // fixed to 1'b0 for encryption
    input      [127:0] data_in,
    input      [127:0] key_in,
    input              valid_in,
    output reg [127:0] data_out,
    output reg         valid_out,
    output reg         done
);

    // Step 2: Initial Setup
    reg [127:0] state_pipeline [0:10]; // Pipeline registers for each encryption stage
    reg [127:0] round_key_pipeline [0:10]; // Pipeline registers for round keys
    reg [3:0]   stage_counter; // Counter for the pipeline stages

    // Step 3: Key Expansion (Inline Key Expansion)
    aes128_key_expansion key_exp_unit (
        .clk(clk),
        .rst(rst),
        .key_in(key_in),
        .round_keys(round_key_pipeline)
    );

    // Step 4: Pipeline Stage Design
    genvar i;
    generate
        for (i = 0; i < 10; i = i + 1) begin : round_stages
            aes128_round round_unit (
                .clk(clk),
                .state_in(state_pipeline[i]),
                .round_key(round_key_pipeline[i]),
                .state_out(state_pipeline[i + 1])
            );
        end
    endgenerate

    // Step 6: Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the pipeline
            stage_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            if (start && valid_in) begin
                // Load the initial state and key
                state_pipeline[0] <= data_in;
                stage_counter <= 0;
            end

            // Advance pipeline stages
            if (stage_counter < 10) begin
                stage_counter <= stage_counter + 1;
            end

            // Set valid_out and done flags
            if (stage_counter == 10) begin
                data_out <= state_pipeline[10];
                valid_out <= 1;
                done <= 1;
            end else begin
                valid_out <= 0;
                done <= 0;
            end
        end
    end

endmodule

// Helper module for AES Key Expansion
module aes128_key_expansion (
    input clk,
    input rst,
    input [127:0] key_in,
    output reg [127:0] round_keys [0:10]
);
    // Implementing AES Key Expansion logic
    integer i;
    reg [31:0] temp;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_keys[0] <= key_in;
            // Generate round keys
            for (i = 1; i < 11; i = i + 1) begin
                temp = round_keys[i-1][127:96];
                temp = {temp[23:0], temp[31:24]}; // Rotate word
                temp = sub_word(temp) ^ rcon(i); // Apply S-box and Rcon
                round_keys[i] <= {round_keys[i-1][95:0], round_keys[i-1][127:96]} ^ {temp, 96'h0};
            end
        end
    end

    function [31:0] sub_word;
        input [31:0] word;
        integer j;
        begin
            for (j = 0; j < 4; j = j + 1) begin
                sub_word[8*j +: 8] = aes_sbox(word[8*j +: 8]);
            end
        end
    endfunction

    function [31:0] rcon;
        input integer round;
        rcon = round == 1 ? 32'h01000000 :
               round == 2 ? 32'h02000000 :
               round == 3 ? 32'h04000000 :
               round == 4 ? 32'h08000000 :
               round == 5 ? 32'h10000000 :
               round == 6 ? 32'h20000000 :
               round == 7 ? 32'h40000000 :
               round == 8 ? 32'h80000000 :
               round == 9 ? 32'h1b000000 :
               round == 10 ? 32'h36000000 : 32'h00000000;
    endfunction
endmodule

// Helper module for AES Round Function
module aes128_round (
    input clk,
    input [127:0] state_in,
    input [127:0] round_key,
    output reg [127:0] state_out
);
    // AES round logic (SubBytes, ShiftRows, MixColumns, AddRoundKey)
    wire [127:0] sub_bytes_out;
    wire [127:0] shift_rows_out;
    wire [127:0] mix_columns_out;

    // SubBytes
    genvar j;
    generate
        for (j = 0; j < 16; j = j + 1) begin : sub_bytes
            assign sub_bytes_out[8*j +: 8] = aes_sbox(state_in[8*j +: 8]);
        end
    endgenerate

    // ShiftRows
    assign shift_rows_out = {sub_bytes_out[127:120], sub_bytes_out[87:80], sub_bytes_out[47:40], sub_bytes_out[7:0],
                             sub_bytes_out[95:88], sub_bytes_out[55:48], sub_bytes_out[15:8], sub_bytes_out[103:96],
                             sub_bytes_out[63:56], sub_bytes_out[23:16], sub_bytes_out[111:104], sub_bytes_out[71:64],
                             sub_bytes_out[31:24], sub_bytes_out[119:112], sub_bytes_out[79:72], sub_bytes_out[39:32]};

    // MixColumns
    assign mix_columns_out = mix_columns(shift_rows_out);

    // AddRoundKey
    always @(posedge clk) begin
        state_out <= mix_columns_out ^ round_key; // AddRoundKey
    end

    function [127:0] mix_columns;
        input [127:0] state;
        // MixColumns logic is implemented here
        // Example implementation for the first column
        integer k;
        for (k = 0; k < 4; k = k + 1) begin
            mix_columns[8*k +: 8] = gf_mult(state[8*k +: 8], 8'd2) ^ 
                                    gf_mult(state[8*((k+1)%4) +: 8], 8'd3) ^
                                    state[8*((k+2)%4) +: 8] ^
                                    state[8*((k+3)%4) +: 8];
        end
    endfunction

    function [7:0] gf_mult;
        input [7:0] a;
        input [7:0] b;
        // GF(2^8) multiplication logic for AES
        // Placeholder for actual multiplication logic
        gf_mult = a * b; // Simplified placeholder
    endfunction
endmodule

// AES S-box function
function [7:0] aes_sbox;
    input [7:0] byte;
    // S-box logic is implemented here
    // Placeholder for actual S-box logic
    aes_sbox = byte; // Placeholder for actual S-box lookup
endfunction