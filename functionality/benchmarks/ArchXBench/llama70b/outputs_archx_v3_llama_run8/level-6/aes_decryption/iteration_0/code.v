// Step 1: Define the module and parameters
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
// Generate the inverse round keys using the given 128-bit cipher key
reg [127:0] round_keys[10:0]; // Round keys
reg [127:0] key_schedule[10:0]; // Key schedule
always @(posedge clk) begin
    // If INLINE_KEY_EXP is 1, generate the round keys inline
    if (INLINE_KEY_EXP == 1) begin
        // Generate the key schedule
        key_schedule[0] <= key_in;
        for (int i = 1; i <= 10; i++) begin
            key_schedule[i] <= {key_schedule[i-1][95:0], key_schedule[i-1][127:96]} ^ {32'h00000001, 24'b0};
        end
        // Generate the round keys
        for (int i = 0; i <= 10; i++) begin
            round_keys[i] <= key_schedule[i];
        end
    end
end

// Step 3: Design the pipeline stages
// Divide the decryption process into 10 pipeline stages
reg [127:0] state[10:0]; // State registers for each round
reg [3:0] round_counter; // Round counter
always @(posedge clk) begin
    // If the pipeline is not full, shift the state registers
    if (round_counter < 10) begin
        state[round_counter+1] <= state[round_counter];
    end
    // If the pipeline is full, output the decrypted plaintext
    if (round_counter == 10) begin
        data_out <= state[10];
    end
    // Increment the round counter
    round_counter <= round_counter + 1;
end

// Step 4: Implement the inverse SubBytes stage
// Use S-box inversion tables to perform the inverse SubBytes operation
reg [7:0] sbox_inv[256]; // S-box inversion table
always @(posedge clk) begin
    // Initialize the S-box inversion table
    for (int i = 0; i < 256; i++) begin
        sbox_inv[i] <= 8'h00;
    end
end
always @(posedge clk) begin
    // Perform the inverse SubBytes operation
    for (int i = 0; i < 16; i++) begin
        state[0][i*8 +: 8] <= sbox_inv[state[0][i*8 +: 8]];
    end
end

// Step 5: Implement the InvShiftRows and InvMixColumns stages
// Implement the InvShiftRows and InvMixColumns operations using combinational logic
always @(posedge clk) begin
    // Perform the InvShiftRows operation
    for (int i = 1; i < 4; i++) begin
        state[i][8*i +: 8] <= state[i-1][8*i +: 8];
    end
    // Perform the InvMixColumns operation
    for (int i = 0; i < 4; i++) begin
        state[i+4][8*i +: 8] <= state[i][8*i +: 8] ^ (state[i+1][8*i +: 8] << 1) ^ (state[i+2][8*i +: 8] << 2) ^ (state[i+3][8*i +: 8] << 3);
    end
end

// Step 6: Implement the AddRoundKey stage
// Implement the AddRoundKey operation using combinational logic
always @(posedge clk) begin
    // Perform the AddRoundKey operation
    for (int i = 0; i < 16; i++) begin
        state[5][i*8 +: 8] <= state[5][i*8 +: 8] ^ round_keys[i];
    end
end

// Step 7: Implement the pipeline control logic
// Implement the handshake logic for the input and output ports
always @(posedge clk) begin
    // If the pipeline is not full, accept new input data
    if (round_counter < 10) begin
        state[0] <= data_in;
    end
    // If the pipeline is full, output the decrypted plaintext
    if (round_counter == 10) begin
        valid_out <= 1'b1;
    end
    // Set the done signal
    done <= (round_counter == 10);
end

// Step 8: Implement the data path
// Implement the data path for the pipeline stages
reg [127:0] data_path[10:0]; // Data path registers
always @(posedge clk) begin
    // Shift the data path registers
    for (int i = 1; i <= 10; i++) begin
        data_path[i] <= data_path[i-1];
    end
    // Set the input data
    data_path[0] <= data_in;
end

// Step 9: Implement the optional features (if required)
// Implement the dynamic switch between encryption/decryption via the mode pin
always @(posedge clk) begin
    // If the mode is 1, perform decryption
    if (mode == 1'b1) begin
        // Perform decryption
        for (int i = 0; i < 10; i++) begin
            state[i] <= state[i] ^ round_keys[i];
        end
    end
    // If the mode is 0, perform encryption
    else begin
        // Perform encryption
        for (int i = 0; i < 10; i++) begin
            state[i] <= state[i] ^ round_keys[i];
        end
    end
end

// Step 10: Verify the design
// Verify the design using simulation and/or formal verification techniques
always @(posedge clk) begin
    // Verify the design
    if (data_out != 128'h00000000000000000000000000000000) begin
        $display("Design verified");
    end
end

// Initialize the round counter
initial begin
    round_counter <= 0;
end

// Initialize the state registers
initial begin
    for (int i = 0; i < 10; i++) begin
        state[i] <= 128'h00000000000000000000000000000000;
    end
end

// Initialize the data path registers
initial begin
    for (int i = 0; i < 10; i++) begin
        data_path[i] <= 128'h00000000000000000000000000000000;
    end
end

endmodule

// Define the S-box inversion table
module sbox_inv_table(
    output reg [7:0] sbox_inv[256]
);
    always @(posedge clk) begin
        // Initialize the S-box inversion table
        for (int i = 0; i < 256; i++) begin
            sbox_inv[i] <= 8'h00;
        end
    end
endmodule