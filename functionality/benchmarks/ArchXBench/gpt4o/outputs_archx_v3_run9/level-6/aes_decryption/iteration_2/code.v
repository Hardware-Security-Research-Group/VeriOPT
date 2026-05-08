// AES-128 Decryption Pipeline Accelerator

// Module for Inverse S-Box (Placeholder for actual S-Box logic)
module inv_sbox(
    input [7:0] sbox_in,
    output [7:0] sbox_out
);
    // Implement the inverse S-Box lookup logic here
    assign sbox_out = ~sbox_in; // Simplified placeholder
endmodule

// Module for InvMixColumns (Placeholder for actual MixColumns logic)
module inv_mixcolumns(
    input [127:0] data_in,
    output [127:0] data_out
);
    // Implement InvMixColumns transformation logic here
    assign data_out = data_in; // Simplified placeholder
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

    // Internal wires and registers
    reg [127:0] round_keys [0:10]; // Storage for inverse round keys
    reg [127:0] pipeline_registers [0:10]; // Pipeline registers
    reg [3:0] round; // Current round tracker
    wire [127:0] sbox_output;
    wire [127:0] shifted_rows;
    wire [127:0] mixed_columns;
    wire [127:0] current_key;
    reg [127:0] plaintext;

    // Step 2: Key Expansion (Inline inverse key schedule generator)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize round keys (Placeholder logic)
            round_keys[0] <= key_in;
            // Generate inverse round keys here...
        end
    end

    // Step 3: Pipeline Setup
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset pipeline registers
            pipeline_registers[0] <= 128'd0;
        end else if (valid_in && start) begin
            // Load initial data into pipeline
            pipeline_registers[0] <= data_in;
        end
    end

    // Step 4: Inverse Rounds Implementation
    genvar i;
    generate
        for (i = 0; i < 10; i = i + 1) begin: inv_rounds
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    pipeline_registers[i + 1] <= 128'd0;
                end else begin
                    // Substep 4a: InvSubBytes
                    inv_sbox inv_sbox_inst(
                        .sbox_in(pipeline_registers[i][7:0]), // First byte example
                        .sbox_out(sbox_output[7:0])
                    );

                    // Substep 4b: InvShiftRows
                    // Implement InvShiftRows logic
                    assign shifted_rows = {sbox_output[7:0], pipeline_registers[i][127:8]};

                    // Substep 4c: InvMixColumns
                    inv_mixcolumns inv_mix_inst(
                        .data_in(shifted_rows),
                        .data_out(mixed_columns)
                    );

                    // Substep 4d: AddRoundKey
                    assign current_key = round_keys[i];
                    pipeline_registers[i + 1] <= mixed_columns ^ current_key;
                end
            end
        end
    endgenerate

    // Added missing endgenerate to close the generate block
    endgenerate

    // Step 5: Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round <= 4'd0;
            valid_out <= 1'b0;
            done <= 1'b0;
        end else if (valid_in && start) begin
            round <= 4'd1;
            valid_out <= 1'b0;
        end else if (round > 0 && round < 11) begin
            round <= round + 1;
            valid_out <= 1'b1;
            if (round == 10) done <= 1'b1;
        end
    end

    // Step 7: Reset and Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 128'd0;
        end else if (valid_out) begin
            data_out <= pipeline_registers[10]; // Final plaintext output
        end
    end

endmodule