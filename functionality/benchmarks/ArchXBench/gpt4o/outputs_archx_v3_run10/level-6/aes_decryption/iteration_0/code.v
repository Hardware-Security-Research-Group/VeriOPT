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

    // Step 2: Declare Internal Registers and Wires
    reg [127:0] state[0:10];  // Pipeline registers for each round
    reg [127:0] round_key[0:10];  // Registers for round keys
    reg [3:0] round_counter;  // Counter to track the current round

    // Step 3: Implement Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            round_counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            if (start && valid_in) begin
                // Start decryption process
                state[0] <= data_in;
                round_key[0] <= key_in;  // Initial round key
                round_counter <= 0;
            end else if (round_counter < 10) begin
                round_counter <= round_counter + 1;
            end else begin
                valid_out <= 1;
                done <= 1;
            end
        end
    end

    // Step 4: Key Expansion Logic
    genvar i;
    generate
        for (i = 1; i <= 10; i = i + 1) begin : key_expansion
            always @(posedge clk) begin
                if (!rst) begin
                    // Perform inverse key expansion
                    round_key[i] <= inverse_key_expansion(round_key[i-1]);  // Proper key expansion logic
                end
            end
        end
    endgenerate

    // Step 5: Implement Decryption Rounds
    generate
        for (i = 1; i <= 10; i = i + 1) begin : decryption_rounds
            always @(posedge clk) begin
                if (!rst) begin
                    // Perform InvSubBytes
                    state[i] <= inv_sub_bytes(state[i-1]);
                    // Perform InvShiftRows
                    state[i] <= inv_shift_rows(state[i]);
                    // Perform InvMixColumns, except for the last round
                    if (i < 10) begin
                        state[i] <= inv_mix_columns(state[i]);
                    end
                    // Perform AddRoundKey
                    state[i] <= state[i] ^ round_key[i];
                end
            end
        end
    endgenerate

    // Step 6: Pipeline Management
    always @(posedge clk) begin
        if (!rst) begin
            if (round_counter == 10) begin
                data_out <= state[10];  // Output the final state
            end
        end
    end

    // Step 8: Handle Reset and Mode Control
    // (Mode control logic is simplified since mode is fixed)

    // Helper functions for AES operations
    function [127:0] inv_sub_bytes(input [127:0] data);
        // Implement InvSubBytes transformation
        // Placeholder logic, replace with actual S-box inversion
        inv_sub_bytes = data;  // Replace with actual transformation
    endfunction

    function [127:0] inv_shift_rows(input [127:0] data);
        // Implement InvShiftRows transformation
        // Placeholder logic, replace with actual row shifting
        inv_shift_rows = data;  // Replace with actual transformation
    endfunction

    function [127:0] inv_mix_columns(input [127:0] data);
        // Implement InvMixColumns transformation
        // Placeholder logic, replace with actual mix columns
        inv_mix_columns = data;  // Replace with actual transformation
    endfunction

    function [127:0] inverse_key_expansion(input [127:0] prev_key);
        // Implement inverse key expansion
        // Placeholder logic, replace with actual key expansion
        inverse_key_expansion = prev_key;  // Replace with actual key expansion
    endfunction

endmodule