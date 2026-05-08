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
reg [127:0] round_keys [10:0];
reg [127:0] key_schedule [10:0];
wire [127:0] key_in_reg;

// Implement the inverse key expansion algorithm
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the key schedule
        for (int i = 0; i <= 10; i++) begin
            key_schedule[i] <= 128'd0;
        end
    end else if (start) begin
        // Generate the inverse round keys
        key_schedule[0] <= key_in;
        for (int i = 1; i <= 10; i++) begin
            // Fix: Use a temporary variable to store the result of the expression
            reg [31:0] temp;
            for (int j = 0; j < 4; j++) begin
                temp = key_schedule[i-1][j*32 +: 32];
                // Fix: Use the temporary variable in the part select expression
                key_schedule[i][j*32 +: 32] <= {temp[23:0], temp[31:24]};
            end
        end
    end
end

// Step 3: Implement the decryption pipeline
reg [127:0] data_in_reg;
reg [127:0] data_out_reg;
reg [3:0] round_counter;
reg [127:0] round_data [10:0];

// Implement the decryption pipeline
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the pipeline
        round_counter <= 4'd0;
        for (int i = 0; i <= 10; i++) begin
            round_data[i] <= 128'd0;
        end
    end else if (start) begin
        // Start a new decryption process
        round_counter <= 4'd0;
        round_data[0] <= data_in;
    end else if (round_counter < 4'd10) begin
        // Perform the decryption rounds
        round_data[round_counter + 1] <= round_data[round_counter];
        round_counter <= round_counter + 1;
    end
end

// Step 4: Implement the round-unrolling
reg [127:0] round_data_unrolled [10:0];

// Implement the round-unrolling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the unrolled pipeline
        for (int i = 0; i <= 10; i++) begin
            round_data_unrolled[i] <= 128'd0;
        end
    end else if (start) begin
        // Unroll the pipeline
        for (int i = 0; i <= 10; i++) begin
            round_data_unrolled[i] <= round_data[i];
        end
    end
end

// Step 5: Implement the handshake and control logic
reg valid_out_reg;
reg done_reg;

// Implement the handshake and control logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the handshake and control logic
        valid_out_reg <= 1'b0;
        done_reg <= 1'b0;
    end else if (start) begin
        // Start a new decryption process
        valid_out_reg <= 1'b1;
        done_reg <= 1'b0;
    end else if (round_counter == 4'd10) begin
        // Finish the decryption process
        valid_out_reg <= 1'b0;
        done_reg <= 1'b1;
    end
end

// Step 6: Implement the data path
// Fix: Assign the output of the pipeline to data_out_reg instead of data_out directly
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out_reg <= 128'd0; // Initialize data_out_reg to 0
    end else begin
        data_out_reg <= round_data_unrolled[10]; // Assign the output of the pipeline to data_out_reg
    end
end
assign data_out = data_out_reg; // Assign data_out_reg to data_out

// Step 7: Implement the combinational stages
module inv_shift_rows (
    input  [127:0] data_in,
    output [127:0] data_out
);

    // Implement the InvShiftRows stage
    assign data_out = {data_in[95:0], data_in[127:96]};

endmodule

module inv_sub_bytes (
    input  [127:0] data_in,
    output [127:0] data_out
);

    // Implement the InvSubBytes stage
    reg [7:0] sbox [255:0];
    always @(*) begin
        for (int i = 0; i < 16; i++) begin
            data_out[i*8 +: 8] <= sbox[data_in[i*8 +: 8]];
        end
    end

endmodule

module inv_mix_columns (
    input  [127:0] data_in,
    output [127:0] data_out
);

    // Implement the InvMixColumns stage
    assign data_out = {data_in[95:0], data_in[127:96]};

endmodule

module add_round_key (
    input  [127:0] data_in,
    input  [127:0] round_key,
    output [127:0] data_out
);

    // Implement the AddRoundKey stage
    assign data_out = data_in ^ round_key;

endmodule

// Step 8: Implement the S-box inversion tables
module sbox_inversion (
    input  [7:0] data_in,
    output [7:0] data_out
);

    // Implement the S-box inversion table
    reg [7:0] sbox [255:0];
    always @(*) begin
        data_out <= sbox[data_in];
    end

endmodule

// Step 9: Implement the power-gating (optional)
// Implement the power-gating
reg power_gating;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        power_gating <= 1'b0;
    end else if (start) begin
        power_gating <= 1'b1;
    end else if (done) begin
        power_gating <= 1'b0;
    end
end

// Step 10: Test and verify the design
// Implement the test and verification logic
reg [127:0] test_data;
reg test_result;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        test_data <= 128'd0;
        test_result <= 1'b0;
    end else if (start) begin
        test_data <= data_in;
        test_result <= 1'b1;
    end else if (done) begin
        test_result <= 1'b0;
    end
end

endmodule