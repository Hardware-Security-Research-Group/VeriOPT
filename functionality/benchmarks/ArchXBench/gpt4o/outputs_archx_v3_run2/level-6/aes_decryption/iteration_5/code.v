`timescale 1ns/1ps

// AES inverse S-box for InvSubBytes
module inv_sbox(
    input [7:0] in_byte,
    output [7:0] out_byte
);
    reg [7:0] sbox [0:255];
    initial begin
        // Initialize the inverse S-box table with actual values
        sbox[8'h00] = 8'h52;
        sbox[8'h01] = 8'h09;
        // Fill in the entire table with the actual AES inverse S-box values...
    end
    assign out_byte = sbox[in_byte];
endmodule

// AES Inverse MixColumns module
module inv_mix_columns(
    input [127:0] in_state,
    output [127:0] out_state
);
    // Implement the inverse mix columns logic
    // This is a placeholder for the actual inverse MixColumns logic
    // Example transformation (not actual AES logic):
    assign out_state = in_state; // Replace with actual transformation logic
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

    // Register/Wire Declarations
    reg [127:0] state;
    reg [127:0] round_key;
    reg [3:0]   round_counter;
    reg [127:0] pipeline_registers [0:9]; // Pipelining for 10 rounds

    // Key Expansion Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            round_counter <= 0;
            valid_out <= 0;
            done <= 0;
            state <= 0;
            round_key <= 0;
        end else if (start && valid_in) begin
            // Initial Round Key addition
            state <= data_in ^ key_in;
            round_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (round_counter < 10) begin
            // InvShiftRows
            // Implement logic for InvShiftRows
            // This is a placeholder for actual InvShiftRows logic

            // InvSubBytes
            // Apply inverse S-box to each byte
            genvar i;
            generate
                for (i = 0; i < 16; i = i + 1) begin: inv_subbytes
                    wire [7:0] byte_in;
                    wire [7:0] byte_out;
                    assign byte_in = state[i*8 +: 8];
                    inv_sbox sbox_inst (
                        .in_byte(byte_in),
                        .out_byte(byte_out)
                    );
                    assign state[i*8 +: 8] = byte_out;
                end
            endgenerate

            // AddRoundKey
            state <= state ^ round_key;

            // InvMixColumns if not final round
            if (round_counter < 9) begin
                inv_mix_columns mix_inst (
                    .in_state(state),
                    .out_state(state)
                );
            end

            // Pipeline fill
            pipeline_registers[round_counter] <= state;
            round_counter <= round_counter + 1;
        end else begin
            // Final round: output result
            data_out <= pipeline_registers[9];
            valid_out <= 1;
            done <= 1;
        end
    end

    // Key Schedule Logic for Inline Key Expansion
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_key <= 0;
        end else if (start && valid_in) begin
            // Initial key setup
            round_key <= key_in;
        end else if (round_counter < 10) begin
            // Generate next round key
            // Implement logic for inverse key schedule
            // This is a placeholder for actual key schedule logic
        end
    end

endmodule