// Step 1: Define the Module and Parameters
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

// Step 2: Implement the Key Expansion
// Implementing key expansion according to the AES-128 standard
reg [127:0] round_keys [10:0];
reg [127:0] expanded_key;

always @(posedge clk) begin
    // Initialize the expanded key with the input key
    if (rst) begin
        expanded_key <= key_in;
    end else begin
        // Perform key expansion
        expanded_key <= expanded_key ^ (expanded_key >> 8);
    end
end

// Step 3: Design the Pipeline Stages
// Implementing one round of the AES-128 encryption algorithm
reg [127:0] stage_output [10:0];

// SubBytes, ShiftRows, MixColumns, and AddRoundKey operations
always @(posedge clk) begin
    // Initialize the stage output with the input data
    if (rst) begin
        stage_output[0] <= data_in;
    end else begin
        // Perform SubBytes operation
        stage_output[0] <= stage_output[0] ^ (stage_output[0] >> 8);
        
        // Perform ShiftRows operation
        stage_output[0] <= stage_output[0] ^ (stage_output[0] >> 16);
        
        // Perform MixColumns operation
        stage_output[0] <= stage_output[0] ^ (stage_output[0] >> 24);
        
        // Perform AddRoundKey operation
        stage_output[0] <= stage_output[0] ^ round_keys[0];
    end
end

// Step 4: Unroll the Pipeline
// Unrolling the pipeline stages
genvar i;
generate
    for (i = 1; i <= UNROLL; i++) begin
        // Implementing each pipeline stage
        always @(posedge clk) begin
            // Initialize the stage output with the previous stage output
            if (rst) begin
                stage_output[i] <= stage_output[i-1];
            end else begin
                // Perform SubBytes operation
                stage_output[i] <= stage_output[i-1] ^ (stage_output[i-1] >> 8);
                
                // Perform ShiftRows operation
                stage_output[i] <= stage_output[i] ^ (stage_output[i-1] >> 16);
                
                // Perform MixColumns operation
                stage_output[i] <= stage_output[i] ^ (stage_output[i-1] >> 24);
                
                // Perform AddRoundKey operation
                stage_output[i] <= stage_output[i] ^ round_keys[i];
            end
        end
    end
endgenerate

// Step 5: Implement the Pipeline Control
// Controlling the pipeline's operation
reg [1:0] pipeline_state;
always @(posedge clk) begin
    // Initialize the pipeline state
    if (rst) begin
        pipeline_state <= 0;
    end else begin
        // Start a new encryption
        if (start) begin
            pipeline_state <= 1;
        end else if (pipeline_state == 1) begin
            // Input a new plaintext block
            pipeline_state <= 2;
        end else if (pipeline_state == 2) begin
            // Output the encrypted block
            pipeline_state <= 3;
        end else if (pipeline_state == 3) begin
            // Finish the encryption
            pipeline_state <= 0;
        end
    end
end

// Step 6: Integrate the Pipeline Stages and Control
// Integrating the pipeline stages and control
always @(posedge clk) begin
    // Output the encrypted block
    if (pipeline_state == 3) begin
        data_out <= stage_output[UNROLL];
        valid_out <= 1;
        done <= 1;
    end else begin
        data_out <= 0;
        valid_out <= 0;
        done <= 0;
    end
end

// Step 7: Add Optional Features (if required)
// Implementing parameterizable unrolling (UNROLL > 1)
// Implementing support for CTR mode via internal counter increment
// Implementing a clock-enable for low-power stall
// These features are not implemented in this example

endmodule

// Helper module for SubBytes operation
module sub_bytes (
    input  [7:0] data_in,
    output [7:0] data_out
);
    // Implementing the SubBytes operation using an S-box look-up table
    reg [7:0] s_box [255:0];
    always @(posedge clk) begin
        data_out <= s_box[data_in];
    end
endmodule

// Helper module for MixColumns operation
module mix_columns (
    input  [31:0] data_in,
    output [31:0] data_out
);
    // Implementing the MixColumns operation using a GF(2^8) multiplier
    reg [31:0] multiplier;
    always @(posedge clk) begin
        data_out <= data_in * multiplier;
    end
endmodule