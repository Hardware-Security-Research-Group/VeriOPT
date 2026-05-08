// AES-128 Decryption Pipeline Accelerator
// This module implements a fully pipelined AES-128 decryption process.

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

    // Parameter Definitions
    localparam ROUNDS = 10;

    // Registers and Wires
    reg [127:0] state; // Current state of decryption
    reg [3:0] round_counter;
    reg [127:0] round_keys [0:ROUNDS]; // Array to store round keys
    reg key_schedule_ready;
    reg [127:0] pipeline_stages [0:ROUNDS-1]; // Pipeline stages for decryption
    reg valid_pipeline [0:ROUNDS-1]; // Valid signal pipeline

    // Step 2: Inline Inverse Key Expansion
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_counter <= 0;
            key_schedule_ready <= 0;
            valid_out <= 0;
            done <= 0;
        end else if (start && valid_in) begin
            // Load initial round key
            round_keys[0] <= key_in;
            key_schedule_ready <= 1;
            round_counter <= 0;
            state <= data_in;
        end else if (key_schedule_ready) begin
            // Generate inverse round keys in reverse order
            if (round_counter < ROUNDS) begin
                round_keys[round_counter + 1] <= inverse_key_schedule(round_keys[round_counter], round_counter); 
                round_counter <= round_counter + 1;
            end else begin
                key_schedule_ready <= 0;
            end
        end
    end

    // Step 4: Setup Pipeline Registers
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < ROUNDS; i = i + 1) begin
                pipeline_stages[i] <= 128'b0;
                valid_pipeline[i] <= 0;
            end
        end else if (key_schedule_ready && round_counter > 0) begin
            // Shift the pipeline stages for each clock cycle
            pipeline_stages[0] <= state;
            valid_pipeline[0] <= valid_in;
            for (i = 1; i < ROUNDS; i = i + 1) begin
                pipeline_stages[i] <= pipeline_stages[i-1];
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
        end
    end

    // Step 5: Inverse Round Operations
    always @(posedge clk) begin
        if (key_schedule_ready && round_counter > 0) begin
            // Perform inverse AES transformations
            state <= inverse_aes_round(pipeline_stages[ROUNDS-1], round_keys[round_counter]);
        end
    end

    // Step 7: Output Logic
    always @(posedge clk) begin
        if (valid_pipeline[ROUNDS-1]) begin
            data_out <= state; // Output the final plaintext
            valid_out <= 1;
            done <= 1;
        end else begin
            valid_out <= 0;
            done <= 0;
        end
    end

    // Step 9: Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 128'b0;
            valid_out <= 0;
            done <= 0;
        end
    end

    // Function to perform inverse AES round transformations
    function [127:0] inverse_aes_round;
        input [127:0] current_state;
        input [127:0] current_key;
        begin
            // Implement InvShiftRows, InvSubBytes, AddRoundKey, InvMixColumns
            inverse_aes_round = inv_mix_columns(add_round_key(inv_sub_bytes(inv_shift_rows(current_state)), current_key));
        end
    endfunction

    // Function for inverse key expansion logic
    function [127:0] inverse_key_schedule;
        input [127:0] current_key;
        input [3:0] round;
        begin
            // Implement the logic to generate the next round key
            inverse_key_schedule = calculate_inverse_key(current_key, round);
        end
    endfunction

    // Example sub-function implementations (placeholders)
    function [127:0] inv_shift_rows;
        input [127:0] state_in;
        begin
            // Implement InvShiftRows logic
            inv_shift_rows = state_in; // Placeholder
        end
    endfunction

    function [127:0] inv_sub_bytes;
        input [127:0] state_in;
        begin
            // Implement InvSubBytes using S-box inversion tables
            inv_sub_bytes = state_in; // Placeholder
        end
    endfunction

    function [127:0] add_round_key;
        input [127:0] state_in;
        input [127:0] round_key;
        begin
            add_round_key = state_in ^ round_key;
        end
    endfunction

    function [127:0] inv_mix_columns;
        input [127:0] state_in;
        begin
            // Implement InvMixColumns logic
            inv_mix_columns = state_in; // Placeholder
        end
    endfunction

    function [127:0] calculate_inverse_key;
        input [127:0] current_key;
        input [3:0] round;
        begin
            // Logic to calculate the inverse key for a round
            calculate_inverse_key = current_key; // Placeholder
        end
    endfunction

endmodule