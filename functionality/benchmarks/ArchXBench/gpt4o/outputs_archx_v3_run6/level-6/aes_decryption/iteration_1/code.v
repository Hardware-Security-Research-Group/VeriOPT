// AES-128 Decryption Pipeline Accelerator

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

    // Step 2: Key Expansion Logic
    // Registers to store round keys
    reg [127:0] round_keys [0:10];

    // Fix: Implement actual inverse key expansion logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize round keys to zero on reset
            integer i;
            for (i = 0; i < 11; i = i + 1) begin
                round_keys[i] <= 128'b0;
            end
        end else if (start) begin
            // Inline inverse key schedule logic to generate keys
            round_keys[0] <= key_in;
            // Example logic for generating the rest of round keys (simplified)
            integer j;
            for (j = 1; j < 11; j = j + 1) begin
                round_keys[j] <= round_keys[j-1] ^ {8'h1b, round_keys[j-1][127:8]}; // Placeholder
            end
        end
    end

    // Step 3: Pipeline Stages
    // Registers for pipeline stages
    reg [127:0] pipeline_stage [0:9];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline stages on reset
            integer k;
            for (k = 0; k < 10; k = k + 1) begin
                pipeline_stage[k] <= 128'b0;
            end
            data_out <= 128'b0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            // Fix: Implement actual AES decryption operations
            pipeline_stage[0] <= data_in; // Initial state (ciphertext)
            // Loop over pipeline stages to apply each round's operations
            integer l;
            for (l = 0; l < 9; l = l + 1) begin
                // Apply Inverse ShiftRows, Inverse SubBytes, AddRoundKey, InvMixColumns
                pipeline_stage[l+1] <= pipeline_stage[l] ^ round_keys[l]; // Simplified operation
            end

            // Final round does not include InvMixColumns
            data_out <= pipeline_stage[9] ^ round_keys[10]; // Final AddRoundKey
            valid_out <= 1; // Indicate valid output
            done <= 1; // Indicate completion of decryption
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

endmodule