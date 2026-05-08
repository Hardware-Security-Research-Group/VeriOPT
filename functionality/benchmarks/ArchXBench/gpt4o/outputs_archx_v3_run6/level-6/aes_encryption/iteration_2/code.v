// AES-128 Encryption Pipeline Accelerator
// Module: aes128_pipeline

module sbox (
    input [7:0] in,
    output [7:0] out
);
    // S-box lookup table
    reg [7:0] sbox_table [0:255];

    // Fix: Ensure path to sbox_table.mem is correct and file exists
    initial begin
        // Initialize S-box table with values
        // Ensure that sbox_table.mem is available in the specified directory
        // and contains the correct S-box values
        $readmemh("sbox_table.mem", sbox_table);
    end

    assign out = sbox_table[in];
endmodule

module key_expansion (
    input clk,
    input rst,
    input [127:0] key_in,
    output reg [127:0] round_keys [0:10]
);
    // Implement the key expansion logic here
    // For demonstration purposes, this is left as a simplified placeholder
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize round keys
            round_keys[0] <= key_in;
            // Further round keys would be computed here
        end else begin
            // Key expansion logic to fill round_keys
        end
    end
endmodule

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

    // Declare internal registers and wires
    reg [127:0] state [0:10]; // For each pipeline stage
    reg [127:0] round_keys [0:10]; // Round keys

    // Instantiate Key Expansion module
    key_expansion key_exp (
        .clk(clk),
        .rst(rst),
        .key_in(key_in),
        .round_keys(round_keys)
    );

    // Step 3: Pipeline Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize pipeline registers
            state[0] <= 128'd0;
            valid_out <= 0;
            done <= 0;
        end else if (valid_in && start) begin
            // Load input data into the first stage
            state[0] <= data_in;
        end
    end

    // Step 4: AES Rounds Implementation
    genvar i;
    generate
        for (i = 0; i < 10; i = i + 1) begin : aes_rounds
            wire [127:0] subbytes_out, shiftrows_out, mixcolumns_out;
            reg [127:0] addroundkey_out;

            // SubBytes
            sbox sbox_inst[15:0] (
                .in(state[i][127:0]),
                .out(subbytes_out[127:0])
            );

            // ShiftRows - simplified for demonstration
            assign shiftrows_out = subbytes_out; // Implement row shifting

            // MixColumns - simplified for demonstration
            assign mixcolumns_out = shiftrows_out; // Implement mix columns

            // AddRoundKey
            always @(*) begin
                addroundkey_out = mixcolumns_out ^ round_keys[i];
            end

            // Pipeline stage progression
            always @(posedge clk) begin
                if (!rst) begin
                    state[i+1] <= addroundkey_out;
                end
            end
        end
    endgenerate

    // Step 5: Pipeline Control Logic
    always @(posedge clk) begin
        if (!rst) begin
            valid_out <= valid_in;
            done <= valid_in;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk) begin
        if (!rst) begin
            data_out <= state[10];
        end
    end

endmodule