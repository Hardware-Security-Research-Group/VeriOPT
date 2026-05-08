`timescale 1ns/1ps

// Step 1: Define helper module for inverse key expansion
module inv_key_expansion (
    input [127:0] key_in,
    input [3:0] round,
    output reg [127:0] round_key
);
    // Implement inverse key expansion logic here
    // For simplicity, this is left abstract
    always @(*) begin
        // Placeholder for key expansion logic
        round_key = key_in; // Modify accordingly for actual implementation
    end
endmodule

// Step 1: Define the main AES-128 Pipeline module
module aes128_pipeline #(
    parameter PIPELINED      = 1,
    parameter UNROLL         = 1,
    parameter INLINE_KEY_EXP = 1
)(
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

    // Internal Registers and Wires
    reg [127:0] pipeline_reg [0:9]; // Pipeline registers for 10 stages
    reg [127:0] round_keys [0:9];   // Registers for round keys
    wire [127:0] temp_data;         // Temporary wire for data processing
    reg [3:0] round_counter;        // Counter for rounds

    // Step 2: State and Control Signals
    reg [1:0] state;
    localparam IDLE = 2'b00, PROCESSING = 2'b01, FINISH = 2'b10;

    // Step 3: Instantiate the inverse key expansion module
    genvar i;
    generate
        for (i = 0; i < 10; i = i + 1) begin : key_expansion
            inv_key_expansion key_exp (
                .key_in(key_in),
                .round(i),
                .round_key(round_keys[i])
            );
        end
    endgenerate

    // Step 4: Pipeline Stages for Inverse Rounds
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 8: Reset Logic
            round_counter <= 0;
            state <= IDLE;
            done <= 0;
            valid_out <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (valid_in && start && mode) begin
                        // Load initial data and keys
                        pipeline_reg[0] <= data_in;
                        round_counter <= 0;
                        state <= PROCESSING;
                    end
                end
                PROCESSING: begin
                    if (round_counter < 10) begin
                        // Process each stage
                        // Stage 1: InvShiftRows
                        // Stage 2: InvSubBytes
                        // Stage 3: AddRoundKey
                        // Stage 4: InvMixColumns
                        // Implement actual logic for each stage
                        // Here we simply pass data for demonstration
                        pipeline_reg[round_counter + 1] <= pipeline_reg[round_counter] ^ round_keys[round_counter];
                        round_counter <= round_counter + 1;
                    end else begin
                        state <= FINISH;
                    end
                end
                FINISH: begin
                    data_out <= pipeline_reg[9]; // Final output
                    valid_out <= 1;
                    done <= 1;
                    state <= IDLE; // Return to idle state
                end
            endcase
        end
    end

endmodule