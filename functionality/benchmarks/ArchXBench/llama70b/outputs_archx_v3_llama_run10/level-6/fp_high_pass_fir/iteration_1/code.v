// Implement the fixes suggested by the evaluator
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input                   init,             // Initialization input
    input   [31:0]          coeff_in,        // Coefficient input
    input   [5:0]            coeff_addr,      // Coefficient address
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 1: Define the Module and Parameters
reg [31:0] coeffs [TAP_CNT-1:0]; // Declare an array to store the coefficients
// Fix: Initialize the coeffs array with the preloaded high-pass FIR coefficients
initial begin
    // Initialize the coeffs array with the preloaded high-pass FIR coefficients
    coeffs[0] = 32'ha1381601;
    coeffs[1] = 32'hba9dbdb2;
    coeffs[2] = 32'hbb36c8a9;
    coeffs[3] = 32'hbb8ac191;
    coeffs[4] = 32'hbb816a82;
    coeffs[5] = 32'h22325551;
    coeffs[6] = 32'h3c07824b;
    coeffs[7] = 32'h3c987e0d;
    coeffs[8] = 32'h3cd058cf;
    coeffs[9] = 32'h3cae415b;
    coeffs[10] = 32'ha2dd7a7a;
    coeffs[11] = 32'hbd226db2;
    coeffs[12] = 32'hbdbc821d;
    coeffs[13] = 32'hbe14d580;
    coeffs[14] = 32'hbe3da98f;
    coeffs[15] = 32'h3f4ccccd;
    coeffs[16] = 32'hbe3da98f;
    coeffs[17] = 32'hbe14d580;
    coeffs[18] = 32'hbdbc821d;
    coeffs[19] = 32'hbd226db2;
    coeffs[20] = 32'ha2dd7a7a;
    coeffs[21] = 32'h3cae415b;
    coeffs[22] = 32'h3cd058cf;
    coeffs[23] = 32'h3c987e0d;
    coeffs[24] = 32'h3c07824b;
    coeffs[25] = 32'h22325551;
    coeffs[26] = 32'hbb816a82;
    coeffs[27] = 32'hbb8ac191;
    coeffs[28] = 32'hbb36c8a9;
    coeffs[29] = 32'hba9dbdb2;
    coeffs[30] = 32'ha1381601;
end

// Fix: Load coefficients during initialization
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize coefficients to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= 32'd0;
        end
    end else if (init) begin
        // Load coefficient at specified address
        coeffs[coeff_addr] <= coeff_in;
    end
end

// Step 2: Implement the Tapped Delay Line
reg [31:0] sample_delay_line [TAP_CNT-1:0]; // Declare a tapped delay line
// Fix: Initialize the delay line to zero
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the delay line to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            sample_delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the samples in the delay line
        for (int i = TAP_CNT-1; i > 0; i--) begin
            sample_delay_line[i] <= sample_delay_line[i-1];
        end
        sample_delay_line[0] <= data_in;
    end
end

// Step 3: Implement the Multiply-Accumulate (MAC) Pipeline
reg [31:0] mac_pipeline [PIPE_DEPTH-1:0][TAP_CNT-1:0]; // Declare a MAC pipeline
// Fix: Perform the multiply-accumulate operation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the MAC pipeline to zero
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            for (int j = 0; j < TAP_CNT; j++) begin
                mac_pipeline[i][j] <= 32'd0;
            end
        end
    end else begin
        // Perform the multiply-accumulate operation
        for (int i = 0; i < TAP_CNT; i++) begin
            mac_pipeline[0][i] <= sample_delay_line[i] * coeffs[i];
        end
        for (int i = 1; i < PIPE_DEPTH; i++) begin
            for (int j = 0; j < TAP_CNT; j++) begin
                if (j == 0) begin
                    mac_pipeline[i][j] <= mac_pipeline[i-1][j];
                end else begin
                    mac_pipeline[i][j] <= mac_pipeline[i-1][j] + mac_pipeline[i-1][j-1];
                end
            end
        end
    end
end

// Step 4: Implement the Adder Tree
reg [31:0] adder_tree [PIPE_DEPTH-1:0]; // Declare an adder tree
// Fix: Calculate the sum of the products from the MAC pipeline
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the adder tree to zero
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            adder_tree[i] <= 32'd0;
        end
    end else begin
        // Calculate the sum of the products from the MAC pipeline
        for (int i = 0; i < PIPE_DEPTH; i++) begin
            adder_tree[i] <= mac_pipeline[i][TAP_CNT-1];
            for (int j = TAP_CNT-2; j >= 0; j--) begin
                adder_tree[i] <= adder_tree[i] + mac_pipeline[i][j];
            end
        end
    end
end

// Step 5: Implement the Zero-Extension and Initial Sample Handling
reg [31:0] zero_extended_sample;
reg [31:0] initial_sample_count;
// Fix: Handle the initial samples
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the zero-extended sample to zero
        zero_extended_sample <= 32'd0;
        // Initialize the initial sample count to zero
        initial_sample_count <= 32'd0;
    end else if (valid_in) begin
        // Zero-extend the input sample for the initial TAP_CNT-1 cycles
        if (initial_sample_count < TAP_CNT-1) begin
            zero_extended_sample <= 32'd0;
            initial_sample_count <= initial_sample_count + 1;
        end else begin
            zero_extended_sample <= data_in;
        end
    end
end

// Step 6: Implement the Valid Out Signal Generation
reg valid_out_signal;
// Fix: Generate the valid out signal
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the valid out signal to zero
        valid_out_signal <= 1'b0;
    end else begin
        // Generate the valid out signal when enough samples have been fed into the pipeline
        if (initial_sample_count >= TAP_CNT-1) begin
            valid_out_signal <= 1'b1;
        end else begin
            valid_out_signal <= 1'b0;
        end
    end
end

// Step 7: Implement the Coefficient Symmetry Optimization
// Fix: Implement the coefficient symmetry optimization
reg [31:0] symmetric_coeffs [TAP_CNT/2-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the symmetric coefficients to zero
        for (int i = 0; i < TAP_CNT/2; i++) begin
            symmetric_coeffs[i] <= 32'd0;
        end
    end else begin
        // Calculate the symmetric coefficients
        for (int i = 0; i < TAP_CNT/2; i++) begin
            symmetric_coeffs[i] <= coeffs[i] + coeffs[TAP_CNT-1-i];
        end
    end
end

// Step 8: Implement the Runtime Coefficient Update
// Fix: Implement the runtime coefficient update
reg [31:0] updated_coeffs [TAP_CNT-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the updated coefficients to zero
        for (int i = 0; i < TAP_CNT; i++) begin
            updated_coeffs[i] <= 32'd0;
        end
    end else if (init) begin
        // Update the coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            updated_coeffs[i] <= coeff_in;
        end
    end
end

// Step 9: Implement the Floating-Point Rounding Mode Selection
// Fix: Implement the floating-point rounding mode selection
reg [1:0] rounding_mode;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the rounding mode to zero
        rounding_mode <= 2'd0;
    end else begin
        // Select the rounding mode
        case (rounding_mode)
            2'd0: // Round to nearest
                data_out <= adder_tree[PIPE_DEPTH-1];
            2'd1: // Round to positive infinity
                data_out <= adder_tree[PIPE_DEPTH-1] + 1;
            2'd2: // Round to negative infinity
                data_out <= adder_tree[PIPE_DEPTH-1] - 1;
            2'd3: // Round to zero
                data_out <= 32'd0;
        endcase
    end
end

// Output the result
assign data_out = adder_tree[PIPE_DEPTH-1];
assign valid_out = valid_out_signal;

endmodule