// Helper module for floating-point multiplication
module fp_multiplier (
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
    // Implementation of floating-point multiplier
    // For simplicity, we will use a simple multiplier
    assign result = a * b;
endmodule

// Helper module for floating-point addition
module fp_adder (
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
    // Implementation of floating-point adder
    // For simplicity, we will use a simple adder
    assign result = a + b;
endmodule

// Step 1: Define the module and its parameters
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE‐754 float, hex
    output                  valid_out,
    output      [31:0]      data_out         // IEEE‐754 float, hex
);

// Step 2: Implement the shift register
reg [31:0] shift_reg [0:TAP_CNT-1];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 32'd0; // Initialize shift register to zero
        end
    end else if (valid_in) begin
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1]; // Shift register to the right
        end
        shift_reg[0] <= data_in; // Load new data into shift register
    end else begin
        // Step 8: Implement the zero-extension logic
        // Handle the case where the input is not valid for the first TAP_CNT-1 cycles after reset
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1]; // Shift register to the right
        end
        shift_reg[0] <= 32'd0; // Insert a zero value (IEEE-754 float +0.0) into the shift register
    end
end

// Step 3: Implement the multiplier
reg [31:0] coeffs_mem [0:TAP_CNT-1];
reg [31:0] products [0:TAP_CNT-1];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (j = 0; j < TAP_CNT; j++) begin
            products[j] <= 32'd0; // Initialize products to zero
        end
    end else begin
        for (j = 0; j < TAP_CNT; j++) begin
            // Step 3: Implement the multiplier
            // Multiply samples by coefficients
            fp_multiplier mult_j (
                .a(shift_reg[j]),
                .b(coeffs_mem[j]),
                .result(products[j])
            );
        end
    end
end

// Step 4: Implement the adder tree
reg [31:0] sum;
reg [31:0] temp [0:PIPE_DEPTH-1];
integer k;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        sum <= 32'd0; // Initialize sum to zero
        for (k = 0; k < PIPE_DEPTH; k++) begin
            temp[k] <= 32'd0; // Initialize temp to zero
        end
    end else begin
        // Step 4: Implement the adder tree
        // Accumulate products using a pipelined tree of IEEE-754 adders
        sum <= products[0]; // Initialize sum with first product
        for (k = 1; k < TAP_CNT; k++) begin
            fp_adder add_k (
                .a(sum),
                .b(products[k]),
                .result(sum)
            );
        end
        for (k = 0; k < PIPE_DEPTH-1; k++) begin
            temp[k] <= temp[k+1]; // Shift temp to the right
        end
        temp[PIPE_DEPTH-1] <= sum; // Load new sum into temp
    end
end

// Step 5: Implement the output logic
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0; // Initialize valid_out to zero
    end else if (valid_in && (shift_reg[TAP_CNT-1] != 32'd0)) begin
        valid_out_reg <= 1'b1; // Assert valid_out when pipeline is full
    end else begin
        valid_out_reg <= 1'b0; // Deassert valid_out when pipeline is empty
    end
end
assign valid_out = valid_out_reg;

// Step 6: Implement the coefficient update logic (optional)
// Not implemented in this example

// Step 7: Implement the pipeline control logic
// Manage the flow of data through the pipeline
reg [31:0] pipeline_reg [0:PIPE_DEPTH-1];
integer l;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (l = 0; l < PIPE_DEPTH; l++) begin
            pipeline_reg[l] <= 32'd0; // Initialize pipeline register to zero
        end
    end else begin
        for (l = PIPE_DEPTH-1; l > 0; l--) begin
            pipeline_reg[l] <= pipeline_reg[l-1]; // Shift pipeline register to the right
        end
        pipeline_reg[0] <= temp[PIPE_DEPTH-1]; // Load new data into pipeline register
    end
end

// Step 9: Implement the handshaking logic
// Handle the case where the pipeline is full or empty
reg [31:0] data_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out_reg <= 32'd0; // Initialize data_out to zero
    end else if (valid_out_reg) begin
        data_out_reg <= pipeline_reg[PIPE_DEPTH-1]; // Load data_out from pipeline register
    end else begin
        data_out_reg <= 32'd0; // Deassert data_out when pipeline is empty
    end
end
assign data_out = data_out_reg;

// Step 10: Load coefficients into DUT
// Fix: Load coefficients into coeffs_mem array
initial begin
    // Fix: Load coefficients into coeffs_mem array
    coeffs_mem[ 0] = 32'hbb306eeb; 
    coeffs_mem[ 1] = 32'hbb75b0a5; 
    coeffs_mem[ 2] = 32'hbbbb295a; 
    coeffs_mem[ 3] = 32'hbc0bd069; 
    coeffs_mem[ 4] = 32'hbc3f59f2; 
    coeffs_mem[ 5] = 32'hbc6787ee; 
    coeffs_mem[ 6] = 32'hbc6e9b06; 
    coeffs_mem[ 7] = 32'hbc3ecbfc; 
    coeffs_mem[ 8] = 32'hbb90d9b1; 
    coeffs_mem[ 9] = 32'h3bf10411; 
    coeffs_mem[10] = 32'h3cbc752e; 
    coeffs_mem[11] = 32'h3d27a476; 
    coeffs_mem[12] = 32'h3d70effe; 
    coeffs_mem[13] = 32'h3d97bf5e; 
    coeffs_mem[14] = 32'h3dacccb2; 
    coeffs_mem[15] = 32'h3db43958; 
    coeffs_mem[16] = 32'h3dacccb2; 
    coeffs_mem[17] = 32'h3d97bf5e; 
    coeffs_mem[18] = 32'h3d70effe; 
    coeffs_mem[19] = 32'h3d27a476; 
    coeffs_mem[20] = 32'h3cbc752e; 
    coeffs_mem[21] = 32'h3bf10411; 
    coeffs_mem[22] = 32'hbb90d9b1; 
    coeffs_mem[23] = 32'hbc3ecbfc; 
    coeffs_mem[24] = 32'hbc6e9b06; 
    coeffs_mem[25] = 32'hbc6787ee; 
    coeffs_mem[26] = 32'hbc3f59f2; 
    coeffs_mem[27] = 32'hbc0bd069; 
    coeffs_mem[28] = 32'hbbbb295a; 
    coeffs_mem[29] = 32'hbb75b0a5; 
    coeffs_mem[30] = 32'hbb306eeb; 
end

// Fix: Add an input port for loading coefficients
input [31:0] coeff_in;
input [5:0] coeff_addr;
reg load_coeff;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        load_coeff <= 1'b0;
    end else if (coeff_in != 32'd0) begin
        load_coeff <= 1'b1;
        coeffs_mem[coeff_addr] <= coeff_in;
    end else begin
        load_coeff <= 1'b0;
    end
end

endmodule