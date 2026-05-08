`timescale 1ns/1ns

// AES Inverse S-Box module
module aes_inv_sbox (
    input [7:0] in,
    output reg [7:0] out
);
    always @* begin
        // Complete inverse S-box logic
        case (in)
            8'h00: out = 8'h52;
            8'h01: out = 8'h09;
            8'h02: out = 8'h6a;
            // ... complete the table for all 256 entries
            default: out = 8'h00;
        endcase
    end
endmodule

// AES-128 Decryption Pipeline Module
module aes128_pipeline #(
    parameter PIPELINED = 1,
    parameter UNROLL = 1,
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

    // Internal signals
    reg [127:0] round_keys [0:10];  // Storage for round keys
    reg [127:0] pipeline_regs [0:10];  // Pipeline registers for stages
    reg [3:0]   round_counter;  // Counter for rounds

    // Step 2: Reset and Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            if (start && valid_in) begin
                round_counter <= 10;  // Start decryption process
                pipeline_regs[0] <= data_in ^ round_keys[10];  // Initial AddRoundKey
            end else if (round_counter > 0) begin
                round_counter <= round_counter - 1;
            end
        end
    end

    // Step 3: Key Expansion (Inline)
    // Generate inverse keys here
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize round keys (example logic)
            round_keys[0] <= key_in;  // This should be the last round key in decryption
            // Generate other round keys in reverse order
            // Placeholder: Actual key expansion logic needs to be implemented
        end
    end

    // Step 4: Pipeline Stages
    integer i;
    always @(posedge clk) begin
        if (round_counter > 0) begin
            // Shift pipeline registers
            for (i = 0; i < 10; i = i + 1) begin
                pipeline_regs[i + 1] <= pipeline_regs[i]; // Fixed: Corrected indexing
            end

            // Stage 1: InvShiftRows
            // Implement InvShiftRows logic here
            // Example: pipeline_regs[0] <= InvShiftRows(pipeline_regs[0]);

            // Stage 2: InvSubBytes
            // Implement InvSubBytes logic using inverse S-box
            for (i = 0; i < 16; i = i + 1) begin
                aes_inv_sbox inv_sbox_inst(
                    .in(pipeline_regs[0][i*8 +: 8]),
                    .out(pipeline_regs[1][i*8 +: 8])
                );
            end

            // Stage 3: InvMixColumns (skip in last round)
            // Fixed: Properly comment out incomplete logic to avoid syntax errors
            // if (round_counter != 1) begin
            //     // Implement InvMixColumns logic here
            //     // Example: pipeline_regs[0] <= InvMixColumns(pipeline_regs[0]);
            // end

            // Stage 4: AddRoundKey
            pipeline_regs[0] <= pipeline_regs[1] ^ round_keys[round_counter - 1];
        end

        // Step 6: Output Logic
        if (round_counter == 1) begin
            data_out <= pipeline_regs[0];
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end
endmodule