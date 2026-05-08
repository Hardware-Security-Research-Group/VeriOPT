// Define a module for pipelined IEEE-754 compliant floating-point multiplier
module fp_multiplier (
    input          clk,
    input  [31:0]  a,
    input  [31:0]  b,
    output [31:0]  result
);
    // Pipelined multiplier logic goes here
    // For illustration, using a simple assign statement
    assign result = a * b;  // Replace with pipelined logic in practice
endmodule

// Define a module for pipelined IEEE-754 compliant floating-point adder
module fp_adder (
    input          clk,
    input  [31:0]  a,
    input  [31:0]  b,
    output [31:0]  result
);
    // Pipelined adder logic goes here
    // For illustration, using a simple assign statement
    assign result = a + b;  // Replace with pipelined logic in practice
endmodule

// Main module for the band-pass FIR filter
module fp_bandpass_fir #(
    parameter TAP_CNT    = 63,  // Number of taps
    parameter PIPE_DEPTH = 2    // Pipeline depth
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input       [31:0]      data_in,         // IEEE‐754 float, hex
    output reg              valid_out,
    output reg [31:0]       data_out         // IEEE‐754 float, hex
);

    // Declare shift register for storing samples
    reg [31:0] shift_reg[TAP_CNT-1:0];

    // Declare product array for storing products of samples and coefficients
    wire [31:0] prod[TAP_CNT-1:0];

    // Declare coefficients memory (preloaded with band-pass coefficients)
    reg [31:0] coeffs_mem[TAP_CNT-1:0];

    // Declare accumulator for summing products
    reg [31:0] sum;

    // Declare valid counter to manage valid_out signal
    integer valid_counter;

    // Shift register logic: shift data through the register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize shift register with zero-extension
            integer i;
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 32'h00000000;
            end
            valid_counter <= 0;  // Reset valid counter
        end else if (valid_in) begin
            // Shift in new data
            shift_reg[0] <= data_in;
            integer j;
            for (j = 1; j < TAP_CNT; j = j + 1) begin
                shift_reg[j] <= shift_reg[j-1];
            end
            valid_counter <= (valid_counter < TAP_CNT) ? valid_counter + 1 : valid_counter;
        end
    end

    // Instantiate pipelined multipliers for each tap
    genvar k;
    generate
        for (k = 0; k < TAP_CNT; k = k + 1) begin : MULTIPLY
            fp_multiplier mult (
                .clk    (clk),
                .a      (shift_reg[k]),
                .b      (coeffs_mem[k]),
                .result (prod[k])
            );
        end
    endgenerate

    // Pipelined adder tree logic: sum up the products
    reg [31:0] adder_stage[TAP_CNT-1:0];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 32'h00000000;  // Reset sum
        end else begin
            // Accumulate products to form the output
            adder_stage[0] <= prod[0];  // Start with the first product
            for (k = 1; k < TAP_CNT; k = k + 1) begin
                adder_stage[k] <= adder_stage[k-1] + prod[k];  // Add each subsequent product
            end
            sum <= adder_stage[TAP_CNT-1];  // Final accumulated sum
        end
    end

    // Manage valid_out signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;  // Reset valid_out
        end else if (valid_counter >= TAP_CNT) begin
            valid_out <= 1;  // Assert valid_out when enough samples are processed
        end else begin
            valid_out <= 0;
        end
    end

    // Assign final sum to data_out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out <= 32'h00000000;  // Reset data_out
        end else if (valid_out) begin
            data_out <= sum;  // Output the accumulated sum
        end
    end

    // Corrected: Initialize coefficients properly
    initial begin
        integer m;
        for (m = 0; m < TAP_CNT; m = m + 1) begin
            coeffs_mem[m] = 32'h3F800000;  // Example coefficients (1.0)
            // Ensure that the coefficients are loaded into the internal memory of the DUT
        end
    end

endmodule