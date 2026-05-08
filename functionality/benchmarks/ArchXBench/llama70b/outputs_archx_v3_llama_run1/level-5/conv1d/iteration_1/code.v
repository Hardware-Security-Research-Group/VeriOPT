// Step 1: Define the Shift-Register Tap Chain
module shift_register #(
    parameter KERNEL_SIZE = 5,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output [DATA_W-1:0] tapped_samples [KERNEL_SIZE-1:0]
);
    reg [DATA_W-1:0] shift_reg [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize the shift register to zero
            for (i = 0; i < KERNEL_SIZE; i++) begin
                shift_reg[i] <= 0;
            end
        end else begin
            // Shift the data into the register
            for (i = KERNEL_SIZE-1; i > 0; i--) begin
                shift_reg[i] <= shift_reg[i-1];
            end
            shift_reg[0] <= data_in;
        end
    end
    assign tapped_samples = shift_reg;
endmodule

// Step 2: Implement the Multiply-Accumulate (MAC) Unit
module mac_unit #(
    parameter KERNEL_SIZE = 5,
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input [DATA_W-1:0] tapped_samples [KERNEL_SIZE-1:0],
    input [DATA_W+GAIN_W-1:0] coefficients [KERNEL_SIZE-1:0],
    output [DATA_W+GAIN_W+3:0] result
);
    reg [DATA_W+GAIN_W+3:0] temp_result;
    integer i;
    always @(*) begin
        temp_result = 0;
        // Multiply each tapped sample with the corresponding coefficient and accumulate
        for (i = 0; i < KERNEL_SIZE; i++) begin
            temp_result = temp_result + (tapped_samples[i] * coefficients[i]);
        end
    end
    assign result = temp_result;
endmodule

// Step 3: Implement the Coefficient Loading and Storage
module coefficient_loader #(
    parameter KERNEL_SIZE = 5,
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input load_coefficients,
    input [DATA_W+GAIN_W-1:0] coefficients_in [KERNEL_SIZE-1:0],
    output [DATA_W+GAIN_W-1:0] coefficients_out [KERNEL_SIZE-1:0]
);
    reg [DATA_W+GAIN_W-1:0] coefficients_reg [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize the coefficient register to zero
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coefficients_reg[i] <= 0;
            end
        end else if (load_coefficients) begin
            // Load the coefficients into the register
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coefficients_reg[i] <= coefficients_in[i];
            end
        end
    end
    assign coefficients_out = coefficients_reg;
endmodule

// Step 4: Implement the Convolution Pipeline
module conv1d #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] data_in,
    output valid_out,
    output [DATA_W+GAIN_W-1:0] data_out
);
    wire [DATA_W-1:0] tapped_samples [KERNEL_SIZE-1:0];
    wire [DATA_W+GAIN_W-1:0] coefficients [KERNEL_SIZE-1:0];
    wire [DATA_W+GAIN_W+3:0] result;
    reg valid_out_reg;
    reg [DATA_W+GAIN_W-1:0] data_out_reg;
    integer i;
    // Instantiate the shift register
    shift_register #(.KERNEL_SIZE(KERNEL_SIZE), .DATA_W(DATA_W)) shift_reg (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .tapped_samples(tapped_samples)
    );
    // Instantiate the coefficient loader
    reg [DATA_W+GAIN_W-1:0] coefficients_in_reg [KERNEL_SIZE-1:0];
    // Fix: Initialize coefficients_in_reg to zero
    initial begin
        for (i = 0; i < KERNEL_SIZE; i++) begin
            coefficients_in_reg[i] = 0;
        end
    end
    coefficient_loader #(.KERNEL_SIZE(KERNEL_SIZE), .DATA_W(DATA_W), .GAIN_W(GAIN_W)) coeff_loader (
        .clk(clk),
        .rst(rst),
        .load_coefficients(1'b0), // assume coefficients are loaded at startup
        .coefficients_in(coefficients_in_reg),
        .coefficients_out(coefficients)
    );
    // Instantiate the MAC unit
    mac_unit #(.KERNEL_SIZE(KERNEL_SIZE), .DATA_W(DATA_W), .GAIN_W(GAIN_W)) mac (
        .tapped_samples(tapped_samples),
        .coefficients(coefficients),
        .result(result)
    );
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 1'b0;
            data_out_reg <= 0;
        end else if (valid_in) begin
            valid_out_reg <= 1'b1;
            // Fix: Truncate the result to DATA_W+GAIN_W bits
            data_out_reg <= result[DATA_W+GAIN_W-1:0];
        end
    end
    assign valid_out = valid_out_reg;
    assign data_out = data_out_reg;
endmodule