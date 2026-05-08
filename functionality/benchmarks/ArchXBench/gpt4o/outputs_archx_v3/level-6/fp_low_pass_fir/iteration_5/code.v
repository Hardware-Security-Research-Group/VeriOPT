// Step 1: Define the module and parameters
module fp_lowpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2   // e.g., two-stage pipelined multiplier/add
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the shift register for storing input samples
reg [31:0] sample_reg [0:TAP_CNT-1]; // Array of 32-bit registers to store input samples
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the shift register
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= 32'd0; // Initialize with zero
        end
    end else if (valid_in) begin
        // Shift the samples
        for (i = TAP_CNT-1; i > 0; i--) begin
            sample_reg[i] <= sample_reg[i-1];
        end
        sample_reg[0] <= data_in;
    end else begin
        // Keep the samples unchanged when valid_in is low
        for (i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= sample_reg[i];
        end
    end
end

// Step 3: Implement the pipelined multiplier
module fp_multiplier #(
    parameter PIPE_DEPTH = 2
) (
    input   [31:0]  a,
    input   [31:0]  b,
    output  [31:0]  result
);
reg [31:0] pipe_reg [0:PIPE_DEPTH-1];
always @(posedge clk) begin
    pipe_reg[0] <= a * b;
    for (int i = 1; i < PIPE_DEPTH; i++) begin
        pipe_reg[i] <= pipe_reg[i-1];
    end
end
assign result = pipe_reg[PIPE_DEPTH-1];
endmodule

// Step 4: Implement the pipelined adder tree
module fp_adder_tree #(
    parameter NUM_INPUTS = TAP_CNT
) (
    input   [31:0]  inputs [0:NUM_INPUTS-1],
    output  [31:0]  result
);
reg [31:0] add_reg [0:NUM_INPUTS-1];
always @(posedge clk) begin
    add_reg[0] <= inputs[0];
    for (int i = 1; i < NUM_INPUTS; i++) begin
        add_reg[i] <= add_reg[i-1] + inputs[i];
    end
end
assign result = add_reg[NUM_INPUTS-1];
endmodule

// Step 5: Implement the coefficient loading
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // Coefficient memory
initial begin
    // Load coefficients
    for (int i = 0; i < TAP_CNT; i++) begin
        coeffs_mem[i] <= 32'h3f800000; // Example coefficient
    end
end

// Step 6: Implement the zero-extension for edge handling
reg [31:0] zero_ext_reg; // Zero extension register
always @(posedge clk) begin
    if (rst) begin
        zero_ext_reg <= 32'd0; // Initialize with zero
    end else begin
        zero_ext_reg <= 32'd0; // Zero extension
    end
end

// Step 7: Implement the valid_out signal generation
reg valid_out_reg;
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 1'b0; // Initialize with zero
    end else if (valid_in) begin
        // Assert valid_out when input pipeline is full
        valid_out_reg <= (sample_reg[TAP_CNT-1] != 32'd0);
    end
end
assign valid_out = valid_out_reg;

// Step 8: Implement the data formatting
// Fix: Added data formatting
reg [7:0] hex_data_out [0:3];
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < 4; i++) begin
            hex_data_out[i] <= 8'd0;
        end
    end else if (valid_out) begin
        // Convert data_out to hex-string form
        for (int i = 0; i < 4; i++) begin
            hex_data_out[i] <= data_out[(i*8)+:8];
        end
    end
end

// Step 9: Implement the optional features
// Fix: Added coefficient load port
input [31:0] coeff_load;
input        coeff_load_en;
always @(posedge clk) begin
    if (rst) begin
        // Initialize coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= 32'h3f800000;
        end
    end else if (coeff_load_en) begin
        // Load coefficients
        coeffs_mem[0] <= coeff_load;
    end
end

// Fix: Added parameterizable pipeline stages
parameter PIPELINE_STAGES = 2;
reg [31:0] pipeline_reg [0:PIPELINE_STAGES-1];
always @(posedge clk) begin
    pipeline_reg[0] <= data_in;
    for (int i = 1; i < PIPELINE_STAGES; i++) begin
        pipeline_reg[i] <= pipeline_reg[i-1];
    end
end

// Fix: Added clock-enable port
input        clk_en;
always @(posedge clk) begin
    if (rst) begin
        // Initialize registers
        for (int i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= 32'd0;
        end
    end else if (clk_en) begin
        // Clock-enable
        for (int i = 0; i < TAP_CNT; i++) begin
            sample_reg[i] <= sample_reg[i];
        end
    end
end

// Step 10: Connect the modules
wire [31:0] mult_result [0:TAP_CNT-1];
fp_multiplier mult [0:TAP_CNT-1] (
    .a(sample_reg),
    .b(coeffs_mem),
    .result(mult_result)
);
wire [31:0] adder_result;
fp_adder_tree add_tree (
    .inputs(mult_result),
    .result(adder_result)
);

// Fix: Added output assignment
always @(posedge clk) begin
    if (rst) begin
        data_out <= 32'd0; // Initialize with zero
    end else if (valid_out) begin
        // Output the result
        data_out <= adder_result;
    end
end
assign valid_out = (sample_reg[TAP_CNT-1] != 32'd0);
// Fix: Added a semicolon at the end of the assign statement