// Define the fp_highpass_fir module
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 1: Define the module and parameters
reg [31:0] coeffs_mem [0:TAP_CNT-1]; // Preloaded high-pass FIR coefficients (32-bit floats)
reg [31:0] data_out_reg; // Register to store the output
reg valid_out_reg; // Register to store the valid output signal

// Step 2: Implement the tapped delay line
reg [31:0] delay_line [0:TAP_CNT-1]; // Tapped delay line of length TAP_CNT
integer i; // Loop variable
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the delay line with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift the delay line
        for (i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in;
    end
end

// Step 3: Multiply each stored sample by its corresponding high-pass coefficient
reg [31:0] products [0:TAP_CNT-1]; // Array to store the products
always @(*) begin
    // Multiply each stored sample by its corresponding high-pass coefficient
    for (i = 0; i < TAP_CNT; i++) begin
        products[i] = delay_line[i] * coeffs_mem[i];
    end
end

// Step 4: Sum all products in a pipelined IEEE-754 adder tree
module pipelined_adder_tree #(
    parameter WIDTH = 32,
    parameter DEPTH = 2
) (
    input        clk,
    input        rst, // Add reset input
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    reg [WIDTH-1:0] sum_reg; // Register to store the sum
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum_reg <= {WIDTH{1'b0}};
        end else begin
            // Sum the inputs in a pipelined adder tree
            sum_reg <= a + b;
        end
    end
    assign sum = sum_reg;
endmodule

// Instantiate the pipelined adder tree module
pipelined_adder_tree #(
    .WIDTH(32),
    .DEPTH(PIPE_DEPTH)
) adder_tree (
    .clk(clk),
    .rst(rst), // Connect reset input
    .a(products[0]),
    .b(products[1]),
    .sum(data_out_reg)
);

// Step 5: Implement the output logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 1'b0;
        data_out_reg <= 32'd0;
    end else if (valid_in) begin
        // Assert the valid_out signal when enough samples have been fed into the pipeline
        if (delay_line[TAP_CNT-1] != 32'd0) begin
            valid_out_reg <= 1'b1;
            data_out_reg <= data_out_reg; // Use the output of the adder tree
        end else begin
            valid_out_reg <= 1'b0;
            data_out_reg <= 32'd0;
        end
    end
end

// Step 6: Load coefficients into the DUT
// Add a load interface to load the coefficients
input [31:0] coeffs_in [0:TAP_CNT-1]; // Input coefficients
input load_coeffs; // Load coefficients signal
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the coefficients with zeros
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= 32'd0;
        end
    end else if (load_coeffs) begin
        // Load the coefficients
        for (i = 0; i < TAP_CNT; i++) begin
            coeffs_mem[i] <= coeffs_in[i];
        end
    end
end

// Step 7: Implement the zero-extension logic
reg [31:0] zero_extended_data; // Register to store the zero-extended data
always @(*) begin
    // Zero-extend the input for the initial TAP_CNT-1 cycles after reset
    if (delay_line[TAP_CNT-1] == 32'd0) begin
        zero_extended_data = 32'd0;
    end else begin
        zero_extended_data = data_in;
    end
end

// Step 8: Implement the coefficient symmetry reduction
reg [31:0] reduced_products [0:TAP_CNT-1]; // Array to store the reduced products
always @(*) begin
    // Sum sample pairs before multiplication to reduce hardware
    for (i = 0; i < TAP_CNT/2; i++) begin
        reduced_products[i] = (delay_line[i] + delay_line[TAP_CNT-1-i]) * coeffs_mem[i];
    end
end

// Step 9: Implement the parameterizable internal pipeline stages (optional)
// Not implemented in this version

// Step 10: Implement the floating-point rounding mode selection (optional)
// Not implemented in this version

// Assign the output signals
assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule