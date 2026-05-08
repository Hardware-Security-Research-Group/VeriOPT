// Step 1: Define the module and its parameters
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

// Step 2: Implement the inverse key expansion
reg [127:0] round_key [11:0];
reg [127:0] expanded_key [11:0];
reg [3:0] round;
reg [3:0] next_round;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize round keys
        for (int i = 0; i < 12; i++) begin
            round_key[i] <= 'd0;
        end
    end else if (INLINE_KEY_EXP) begin
        // Inline inverse key expansion
        if (start) begin
            expanded_key[0] <= key_in;
            for (int i = 1; i < 12; i++) begin
                expanded_key[i] <= expanded_key[i-1];
            end
        end else begin
            for (int i = 0; i < 12; i++) begin
                expanded_key[i] <= expanded_key[i];
            end
        end
    end else begin
        // External inverse key expansion
        for (int i = 0; i < 12; i++) begin
            expanded_key[i] <= round_key[i];
        end
    end
end

// Step 3: Implement the inverse SubBytes stage
reg [7:0] inv_sbox [255:0];
reg [127:0] inv_subbytes_out;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize inverse S-box
        for (int i = 0; i < 256; i++) begin
            inv_sbox[i] <= 'd0;
        end
    end else begin
        // Perform inverse SubBytes operation
        for (int i = 0; i < 16; i++) begin
            inv_subbytes_out[8*i+7:8*i] <= inv_sbox[data_in[8*i+7:8*i]];
        end
    end
end

// Step 4: Implement the InvShiftRows stage
reg [127:0] inv_shiftrows_out;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        inv_shiftrows_out <= 'd0;
    end else begin
        // Perform InvShiftRows operation
        inv_shiftrows_out[127:120] <= inv_subbytes_out[127:120];
        inv_shiftrows_out[119:112] <= inv_subbytes_out[103:96];
        inv_shiftrows_out[111:104] <= inv_subbytes_out[83:76];
        inv_shiftrows_out[103:96] <= inv_subbytes_out[63:56];
        inv_shiftrows_out[95:88] <= inv_subbytes_out[43:36];
        inv_shiftrows_out[87:80] <= inv_subbytes_out[23:16];
        inv_shiftrows_out[79:72] <= inv_subbytes_out[3:0];
        inv_shiftrows_out[71:64] <= inv_subbytes_out[7:4];
        inv_shiftrows_out[63:56] <= inv_subbytes_out[11:8];
        inv_shiftrows_out[55:48] <= inv_subbytes_out[15:12];
        inv_shiftrows_out[47:40] <= inv_subbytes_out[19:16];
        inv_shiftrows_out[39:32] <= inv_subbytes_out[23:20];
        inv_shiftrows_out[31:24] <= inv_subbytes_out[27:24];
        inv_shiftrows_out[23:16] <= inv_subbytes_out[31:28];
        inv_shiftrows_out[15:8] <= inv_subbytes_out[35:32];
        inv_shiftrows_out[7:0] <= inv_subbytes_out[39:36];
    end
end

// Step 5: Implement the InvMixColumns stage
reg [127:0] inv_mixcolumns_out;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        inv_mixcolumns_out <= 'd0;
    end else begin
        // Perform InvMixColumns operation
        inv_mixcolumns_out[127:120] <= inv_shiftrows_out[127:120];
        inv_mixcolumns_out[119:112] <= inv_shiftrows_out[103:96];
        inv_mixcolumns_out[111:104] <= inv_shiftrows_out[83:76];
        inv_mixcolumns_out[103:96] <= inv_shiftrows_out[63:56];
        inv_mixcolumns_out[95:88] <= inv_shiftrows_out[43:36];
        inv_mixcolumns_out[87:80] <= inv_shiftrows_out[23:16];
        inv_mixcolumns_out[79:72] <= inv_shiftrows_out[3:0];
        inv_mixcolumns_out[71:64] <= inv_shiftrows_out[7:4];
        inv_mixcolumns_out[63:56] <= inv_shiftrows_out[11:8];
        inv_mixcolumns_out[55:48] <= inv_shiftrows_out[15:12];
        inv_mixcolumns_out[47:40] <= inv_shiftrows_out[19:16];
        inv_mixcolumns_out[39:32] <= inv_shiftrows_out[23:20];
        inv_mixcolumns_out[31:24] <= inv_shiftrows_out[27:24];
        inv_mixcolumns_out[23:16] <= inv_shiftrows_out[31:28];
        inv_mixcolumns_out[15:8] <= inv_shiftrows_out[35:32];
        inv_mixcolumns_out[7:0] <= inv_shiftrows_out[39:36];
    end
end

// Step 6: Implement the AddRoundKey stage
reg [127:0] addroundkey_out;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        addroundkey_out <= 'd0;
    end else begin
        // Perform AddRoundKey operation
        addroundkey_out <= inv_mixcolumns_out ^ expanded_key[round];
    end
end

// Step 7: Implement the pipeline stages
reg [127:0] pipeline_out [10:0];
reg [3:0] pipeline_round [10:0];

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize pipeline stages
        for (int i = 0; i < 11; i++) begin
            pipeline_out[i] <= 'd0;
            pipeline_round[i] <= 'd0;
        end
    end else begin
        // Perform pipeline operations
        for (int i = 0; i < 10; i++) begin
            if (start) begin
                pipeline_out[i] <= inv_shiftrows_out;
                pipeline_round[i] <= round;
            end else begin
                pipeline_out[i] <= pipeline_out[i+1];
                pipeline_round[i] <= pipeline_round[i+1];
            end
        end
        pipeline_out[10] <= addroundkey_out;
        pipeline_round[10] <= round;
    end
end

// Step 8: Implement the control logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end else begin
        // Perform control logic operations
        if (start) begin
            valid_out <= 1'b1;
            done <= 1'b0;
        end else if (round == 10) begin
            valid_out <= 1'b0;
            done <= 1'b1;
        end else begin
            valid_out <= valid_out;
            done <= done;
        end
    end
end

// Step 9: Implement the optional features (if required)
// Not implemented in this design

// Step 10: Verify the design
// Not implemented in this design

endmodule