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

    // Generate round keys using inverse key schedule
    // Note: This is a simplified representation; actual key schedule logic is needed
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
            // Additional logic for generating the rest of round keys
        end
    end

    // Step 3: Pipeline Stages
    // Registers for pipeline stages
    reg [127:0] pipeline_stage [0:9];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline stages on reset
            integer j;
            for (j = 0; j < 10; j = j + 1) begin
                pipeline_stage[j] <= 128'b0;
            end
            data_out <= 128'b0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in) begin
            // Step through each pipeline stage
            pipeline_stage[0] <= data_in; // Initial state (ciphertext)
            // Loop over pipeline stages to apply each round's operations
            integer k;
            for (k = 0; k < 10; k = k + 1) begin
                // Apply Inverse ShiftRows, Inverse SubBytes, AddRoundKey, InvMixColumns
                // Example for one round; actual operations should be implemented
                pipeline_stage[k+1] <= pipeline_stage[k] ^ round_keys[k]; // Placeholder operation
            end

            // Final round produces the output data
            data_out <= pipeline_stage[9] ^ round_keys[10]; // Final AddRoundKey
            valid_out <= 1; // Indicate valid output
            done <= 1; // Indicate completion of decryption
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

endmodule