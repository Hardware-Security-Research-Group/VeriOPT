// Step 1: Define the Module and Parameters
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,         // IEEE-754 float, hex
    input   [31:0]          coeffs_in [0:TAP_CNT-1], // Input coefficients
    input                   load_coeffs,      // Load coefficients signal
    output                  valid_out,
    output  [31:0]          data_out         // IEEE-754 float, hex
);

// Step 2: Implement the Tapped Delay Line
reg [31:0] delay_line [0:TAP_CNT-1]; // Tapped delay line
reg [31:0] data_out_delay; // Delayed data out

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize delay line with zeros
        for (int i = 0; i < TAP_CNT; i++) begin
            delay_line[i] <= 32'd0;
        end
    end else if (valid_in) begin
        // Shift samples through delay line
        for (int i = TAP_CNT-1; i > 0; i--) begin
            delay_line[i] <= delay_line[i-1];
        end
        delay_line[0] <= data_in;
    end
end

// Step 3: Load Coefficients
reg [31:0] coeffs [0:TAP_CNT-1]; // Coefficient registers

// Load coefficients into internal signals
always @(posedge clk) begin
    if (load_coeffs) begin
        // Load coefficients from input coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            coeffs[i] <= coeffs_in[i];
        end
    end
end

// Step 4: Multiply Samples by Coefficients
reg [31:0] products [0:TAP_CNT-1]; // Product registers
reg [31:0] product_out; // Product output

// Helper module for floating-point multiplication
module fp_mult (
    input [31:0] a,
    input [31:0] b,
    output [31:0] out
);
    // Implementation of floating-point multiplication
    // Using IEEE-754 floating-point representation
    reg [31:0] sign_a, sign_b, exp_a, exp_b, mant_a, mant_b;
    reg [31:0] sign_out, exp_out, mant_out;
    always @(posedge a or posedge b) begin
        sign_a <= a[31];
        sign_b <= b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        // Calculate the product
        sign_out <= sign_a ^ sign_b;
        exp_out <= exp_a + exp_b;
        mant_out <= mant_a * mant_b;
        out <= {sign_out, exp_out, mant_out};
    end
endmodule

always @(posedge clk) begin
    // Multiply samples by coefficients
    for (int i = 0; i < TAP_CNT; i++) begin
        fp_mult mult_i (.a(delay_line[i]), .b(coeffs[i]), .out(products[i]));
    end
end

// Step 5: Sum Products in a Pipelined Adder Tree
reg [31:0] sum_out; // Sum output
reg [31:0] sum_delay [0:PIPE_DEPTH-1]; // Sum delay registers

// Helper module for floating-point addition
module fp_add (
    input [31:0] a,
    input [31:0] b,
    output [31:0] out
);
    // Implementation of floating-point addition
    // Using IEEE-754 floating-point representation
    reg [31:0] sign_a, sign_b, exp_a, exp_b, mant_a, mant_b;
    reg [31:0] sign_out, exp_out, mant_out;
    always @(posedge a or posedge b) begin
        sign_a <= a[31];
        sign_b <= b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        // Calculate the sum
        sign_out <= sign_a;
        exp_out <= exp_a;
        mant_out <= mant_a + mant_b;
        out <= {sign_out, exp_out, mant_out};
    end
endmodule

always @(posedge clk) begin
    // Sum products in a pipelined adder tree
    sum_out <= products[0];
    for (int i = 1; i < TAP_CNT; i++) begin
        fp_add add_i (.a(sum_out), .b(products[i]), .out(sum_out));
    end
    // Pipeline the sum
    for (int i = PIPE_DEPTH-1; i > 0; i--) begin
        sum_delay[i] <= sum_delay[i-1];
    end
    sum_delay[0] <= sum_out;
end

// Step 6: Implement Zero-Extension and Initial Conditions
reg [31:0] zero_ext; // Zero extension register

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize zero extension with zeros
        zero_ext <= 32'd0;
    end else if (~valid_in) begin
        // Zero extend for initial TAP_CNT-1 cycles
        zero_ext <= 32'd0;
    end else begin
        // No zero extension
        zero_ext <= 32'd0;
    end
end

// Step 7: Implement Valid Out and Data Out
reg valid_out_delay; // Valid out delay

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize valid out with zeros
        valid_out_delay <= 1'b0;
    end else if (valid_in) begin
        // Assert valid out when enough samples have been fed into pipeline
        valid_out_delay <= 1'b1;
    end else begin
        // Deassert valid out
        valid_out_delay <= 1'b0;
    end
end

assign valid_out = valid_out_delay;
assign data_out = sum_delay[PIPE_DEPTH-1];

// Step 8: Implement Optional Features (if desired)
// Not implemented in this example

endmodule

// Helper module for floating-point multiplication
module fp_mult (
    input [31:0] a,
    input [31:0] b,
    output [31:0] out
);
    // Implementation of floating-point multiplication
    // Using IEEE-754 floating-point representation
    reg [31:0] sign_a, sign_b, exp_a, exp_b, mant_a, mant_b;
    reg [31:0] sign_out, exp_out, mant_out;
    always @(posedge a or posedge b) begin
        sign_a <= a[31];
        sign_b <= b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        // Calculate the product
        sign_out <= sign_a ^ sign_b;
        exp_out <= exp_a + exp_b;
        mant_out <= mant_a * mant_b;
        out <= {sign_out, exp_out, mant_out};
    end
endmodule

// Helper module for floating-point addition
module fp_add (
    input [31:0] a,
    input [31:0] b,
    output [31:0] out
);
    // Implementation of floating-point addition
    // Using IEEE-754 floating-point representation
    reg [31:0] sign_a, sign_b, exp_a, exp_b, mant_a, mant_b;
    reg [31:0] sign_out, exp_out, mant_out;
    always @(posedge a or posedge b) begin
        sign_a <= a[31];
        sign_b <= b[31];
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        // Calculate the sum
        sign_out <= sign_a;
        exp_out <= exp_a;
        mant_out <= mant_a + mant_b;
        out <= {sign_out, exp_out, mant_out};
    end
endmodule