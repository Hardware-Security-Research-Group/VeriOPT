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

// Step 2: State Initialization and Reset Logic
reg [127:0] state;          // Intermediate state register
reg [127:0] round_key;      // Current round key
reg [3:0]   round;          // Round counter
wire [127:0] key_schedule [0:10]; // Array for expanded keys

// Step 3: Inverse Key Expansion (Inline)
generate
    if (INLINE_KEY_EXP) begin
        // Inline inverse key expansion logic
        aes128_inverse_key_expansion key_exp(
            .clk(clk),
            .rst(rst),
            .key_in(key_in),
            .key_schedule(key_schedule)
        );
    end
endgenerate

// Step 4: Pipeline Setup
// Fix: Declare the outputs of functions as reg to assign them inside the always block
reg [127:0] inv_shift_rows_out; // Changed from wire to reg
reg [127:0] inv_sub_bytes_out;  // Changed from wire to reg
reg [127:0] add_round_key_out;  // Changed from wire to reg
reg [127:0] inv_mix_columns_out;// Changed from wire to reg

// Step 5: Pipeline Execution
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 2: Reset state and counters
        state <= 128'b0;
        round_key <= 128'b0;
        round <= 4'd0;
        valid_out <= 1'b0;
        done <= 1'b0;
    end else if (start && valid_in) begin
        // Load data into the pipeline
        state <= data_in;
        round_key <= key_schedule[0];
        round <= 4'd0;
    end else if (round < 10) begin
        // Perform the decryption round
        inv_shift_rows_out <= inv_shift_rows(state);
        inv_sub_bytes_out <= inv_sub_bytes(inv_shift_rows_out);
        add_round_key_out <= add_round_key(inv_sub_bytes_out, round_key);
        inv_mix_columns_out <= inv_mix_columns(add_round_key_out);
        
        // Update the state and round key for the next round
        state <= inv_mix_columns_out;
        round_key <= key_schedule[round + 1];
        round <= round + 1;
    end else begin
        // Step 7: Pipeline Completion and Output
        data_out <= add_round_key(state, round_key); // Final AddRoundKey
        valid_out <= 1'b1;
        done <= 1'b1;
    end
end

// Step 8: Handshake Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end else if (valid_in && start) begin
        valid_out <= 1'b0; // Reset valid_out if new data is incoming
    end
end

// Helper functions for AES operations
function [127:0] inv_shift_rows(input [127:0] state);
    // Implement the inverse shift rows operation
    // (Logic for shifting rows back to original positions)
    // Example: inv_shift_rows = some_permutation(state);
endfunction

function [127:0] inv_sub_bytes(input [127:0] state);
    // Implement the inverse sub bytes operation using S-box inversion
    // Example: inv_sub_bytes = apply_inverse_sbox(state);
endfunction

function [127:0] add_round_key(input [127:0] state, input [127:0] round_key);
    // XOR state with round key
    add_round_key = state ^ round_key;
endfunction

function [127:0] inv_mix_columns(input [127:0] state);
    // Implement the inverse mix columns operation
    // (Matrix multiplication over GF(2^8) with fixed polynomial)
    // Example: inv_mix_columns = mix_columns_transformation(state);
endfunction

endmodule

module aes128_inverse_key_expansion(
    input clk,
    input rst,
    input [127:0] key_in,
    output reg [127:0] key_schedule [0:10]
);
    // Inline inverse key expansion logic
    // Implement logic to generate round keys in reverse order
    // Example: for each round, compute the round key based on previous round
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all keys
            integer i;
            for (i = 0; i <= 10; i = i + 1) begin
                key_schedule[i] <= 128'b0;
            end
        end else begin
            // Perform key expansion
            // Fill key_schedule with expanded keys
        end
    end
endmodule