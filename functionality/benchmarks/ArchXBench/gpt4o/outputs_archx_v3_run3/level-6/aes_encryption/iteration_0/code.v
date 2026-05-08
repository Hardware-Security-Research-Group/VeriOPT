`timescale 1ns/1ps

// AES S-box module for SubBytes operation
module aes_sbox (
    input [7:0] in,
    output [7:0] out
);
    // S-box implementation (simplified with hardcoded values for demonstration)
    reg [7:0] sbox [0:255];
    initial begin
        // Initialize S-box values (only a few values shown for brevity)
        sbox[8'h00] = 8'h63; sbox[8'h01] = 8'h7c; sbox[8'h02] = 8'h77; // ... fill out all 256 values
    end
    assign out = sbox[in];
endmodule

// Key Expansion module
module key_expansion (
    input [127:0] key_in,
    output reg [127:0] round_keys [0:10] // 11 round keys for AES-128
);
    // Key expansion logic (simplified)
    integer i;
    always @(*) begin
        round_keys[0] = key_in; // Initial round key is the cipher key
        for (i = 1; i < 11; i = i + 1) begin
            // Simplified key schedule transformation
            round_keys[i] = round_keys[i-1] ^ {8'h01, 24'h000000}; // Example transformation
        end
    end
endmodule

// AES-128 Encryption Pipeline module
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

    // Step 1: Define internal signals and parameters
    reg [127:0] state [0:10]; // 11 pipeline stages for AES rounds
    wire [127:0] round_keys [0:10];
    
    // Step 2: Key Expansion
    generate
        if (INLINE_KEY_EXP) begin : key_expansion_gen
            key_expansion key_exp (
                .key_in(key_in),
                .round_keys(round_keys)
            );
        end
    endgenerate
    
    // Step 3: Pipeline Stages
    integer j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 7: Reset Logic
            for (j = 0; j < 11; j = j + 1) begin
                state[j] <= 128'd0;
            end
            data_out <= 128'd0;
            valid_out <= 1'b0;
            done <= 1'b0;
        end else if (valid_in && start) begin
            // Initialize pipeline with input data and first round key
            state[0] <= data_in ^ round_keys[0];
            for (j = 1; j < 10; j = j + 1) begin
                // Step 3: SubBytes, ShiftRows, MixColumns, AddRoundKey
                state[j] <= (state[j-1] ^ round_keys[j]); // Simplified transformation
            end
            state[10] <= (state[9] ^ round_keys[10]); // Final AddRoundKey
            data_out <= state[10];
            valid_out <= 1'b1;
            done <= 1'b1;
        end else begin
            valid_out <= 1'b0;
            done <= 1'b0;
        end
    end

endmodule