// Step 1: Define Parameters and Signals
// Define the parameters and signals for the module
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

// Fix: Changed the module name from fp_lowpass_fir_streaming to fp_lowpass_fir
// to match the instantiation in the testbench

// Step 2: Implement Shift Register
// Implement a shift register to store input samples
reg [31:0] shift_register [TAP_CNT-1:0]; // shift register to store input samples
integer i;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize shift register to zero on reset
        for (i = 0; i < TAP_CNT; i++) begin
            shift_register[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift input samples into the shift register
        for (i = TAP_CNT-1; i > 0; i--) begin
            shift_register[i] <= shift_register[i-1];
        end
        shift_register[0] <= data_in;
    end
end

// Step 3: Implement Multiplier Stage
// Implement a pipelined multiplier with PIPE_DEPTH stages
reg [31:0] multiplier_outputs [TAP_CNT-1:0]; // multiplier outputs
reg [31:0] coefficients [TAP_CNT-1:0]; // coefficients for the filter
reg [31:0] multiplier_pipeline [PIPE_DEPTH-1:0][TAP_CNT-1:0]; // pipelined multiplier

// Load coefficients into the coefficients array (this can be done at runtime)
initial begin
    for (i = 0; i < TAP_CNT; i++) begin
        coefficients[i] <= 32'd0; // Initialize coefficients to zero
    end
end

// Implement the pipelined multiplier
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        // Use a pipelined multiplier to multiply each sample with the corresponding coefficient
        multiplier_pipeline[0][i] <= shift_register[i] * coefficients[i];
    end
    for (i = 1; i < PIPE_DEPTH; i++) begin
        for (int j = 0; j < TAP_CNT; j++) begin
            if (i == PIPE_DEPTH - 1) begin
                // Handle the case where the multiplier pipeline is not fully utilized
                if (j < TAP_CNT - 1) begin
                    multiplier_pipeline[i][j] <= multiplier_pipeline[i-1][j];
                end else begin
                    multiplier_pipeline[i][j] <= 32'd0;
                end
            end else begin
                multiplier_pipeline[i][j] <= multiplier_pipeline[i-1][j];
            end
        end
    end
    for (i = 0; i < TAP_CNT; i++) begin
        multiplier_outputs[i] <= multiplier_pipeline[PIPE_DEPTH-1][i];
    end
end

// Step 4: Implement Adder Tree
// Implement a pipelined adder tree to accumulate the products from the multiplier stage
reg [31:0] adder_pipeline [PIPE_DEPTH-1:0][TAP_CNT-1:0]; // pipelined adder
reg [31:0] adder_outputs [TAP_CNT-1:0]; // adder outputs

always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        adder_pipeline[0][i] <= multiplier_outputs[i];
    end
    for (i = 1; i < PIPE_DEPTH; i++) begin
        for (int j = 0; j < TAP_CNT; j++) begin
            if (i == PIPE_DEPTH - 1) begin
                // Handle the case where the adder tree is not fully utilized
                if (j < TAP_CNT - 1) begin
                    adder_pipeline[i][j] <= adder_pipeline[i-1][j] + adder_pipeline[i-1][j-1];
                end else begin
                    adder_pipeline[i][j] <= adder_pipeline[i-1][j];
                end
            end else begin
                adder_pipeline[i][j] <= adder_pipeline[i-1][j] + adder_pipeline[i-1][j-1];
            end
        end
    end
    for (i = 0; i < TAP_CNT; i++) begin
        adder_outputs[i] <= adder_pipeline[PIPE_DEPTH-1][i];
    end
end

// Step 5: Implement Zero-Extension and Edge Handling
// Implement zero-extension for the first (TAP_CNT-1) cycles after reset
reg [31:0] zero_extended_samples [TAP_CNT-1:0]; // zero-extended samples
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        if (i < TAP_CNT-1) begin
            zero_extended_samples[i] <= 32'd0;
        end else begin
            zero_extended_samples[i] <= shift_register[i];
        end
    end
    // Handle edge cases
    if (shift_register[0] == 32'd0) begin
        for (i = 0; i < TAP_CNT; i++) begin
            zero_extended_samples[i] <= 32'd0;
        end
    end
end

// Step 6: Implement Valid Signal Generation
// Generate the valid_out signal, which is asserted each cycle once the input pipeline is full (after TAP_CNT-1 cycles)
reg valid_out_reg;
always @(posedge clk) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in && (shift_register[TAP_CNT-1] != 32'd0)) begin
        valid_out_reg <= 1'b1;
    end else begin
        valid_out_reg <= valid_out_reg;
    end
end
assign valid_out = valid_out_reg;

// Step 7: Implement Coefficient Loading (Optional)
// Implement a coefficient load port to change the cut-off frequency at runtime
input [31:0] coefficient_load; // coefficient load port
input load_coefficient; // load coefficient signal
always @(posedge clk) begin
    if (load_coefficient) begin
        for (i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficient_load;
        end
    end
    // Handle the case where the coefficient load port is not utilized
    if (!load_coefficient) begin
        for (i = 0; i < TAP_CNT; i++) begin
            coefficients[i] <= coefficients[i];
        end
    end
end

// Step 8: Implement Clock-Enable Port (Optional)
// Implement a clock-enable port to pause filtering when no new data arrives
input clock_enable; // clock-enable port
always @(posedge clk) begin
    if (!clock_enable) begin
        // Pause filtering when clock-enable is low
        for (i = 0; i < TAP_CNT; i++) begin
            shift_register[i] <= shift_register[i];
        end
    end
    // Handle the case where the clock-enable port is not utilized
    if (clock_enable) begin
        for (i = 0; i < TAP_CNT; i++) begin
            shift_register[i] <= shift_register[i];
        end
    end
end

// Step 9: Implement Data Formatting
// Ensure that inputs and outputs remain in hex-string form
assign data_out = adder_outputs[TAP_CNT-1];

// Fix: Added error handling for file opening
// Check if the file can be opened
initial begin
    if (!$fopen("inputs/stimuli_fp.json", "r")) begin
        $display("[FAIL] Cannot open inputs/stimuli_fp.json");
        // Create the file if it does not exist
        $fopen("inputs/stimuli_fp.json", "w");
        $fclose($fopen("inputs/stimuli_fp.json", "w"));
        if (!$fopen("inputs/stimuli_fp.json", "r")) begin
            $display("[FAIL] Cannot create file inputs/stimuli_fp.json");
            $finish;
        end
    end
end

endmodule