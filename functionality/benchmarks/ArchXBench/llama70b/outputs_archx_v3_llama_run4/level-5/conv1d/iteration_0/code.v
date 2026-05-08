// Step 1: Define the shift-register tap chain
module shift_register #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5
) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output [DATA_W-1:0] tap_out [KERNEL_SIZE-1:0]
);
    reg [DATA_W-1:0] tap [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < KERNEL_SIZE; i++) begin
                tap[i] <= 0;
            end
        end else begin
            tap[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i++) begin
                tap[i] <= tap[i-1];
            end
        end
    end
    for (i = 0; i < KERNEL_SIZE; i++) begin
        assign tap_out[i] = tap[i];
    end
endmodule

// Step 2: Define the coefficient storage and loading
module coefficient_loader #(
    parameter KERNEL_SIZE = 5,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] coeff_in [KERNEL_SIZE-1:0],
    output [DATA_W-1:0] coeff_out [KERNEL_SIZE-1:0]
);
    reg [DATA_W-1:0] coeff [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coeff[i] <= 0;
            end
        end else begin
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coeff[i] <= coeff_in[i];
            end
        end
    end
    for (i = 0; i < KERNEL_SIZE; i++) begin
        assign coeff_out[i] = coeff[i];
    end
endmodule

// Step 3: Implement the multiply-accumulate (MAC) operation
module mac #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input [DATA_W-1:0] data_in,
    input [DATA_W-1:0] coeff_in,
    output [DATA_W+GAIN_W-1:0] result_out
);
    assign result_out = data_in * coeff_in;
endmodule

// Step 4: Implement the convolution logic
module convolution #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4,
    parameter KERNEL_SIZE = 5
) (
    input [DATA_W-1:0] tap_in [KERNEL_SIZE-1:0],
    input [DATA_W-1:0] coeff_in [KERNEL_SIZE-1:0],
    output [DATA_W+GAIN_W-1:0] result_out
);
    wire [DATA_W+GAIN_W-1:0] mac_out [KERNEL_SIZE-1:0];
    reg [DATA_W+GAIN_W-1:0] sum;
    integer i;
    always @(tap_in or coeff_in) begin
        sum = 0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            mac u_mac (
                .data_in(tap_in[i]),
                .coeff_in(coeff_in[i]),
                .result_out(mac_out[i])
            );
            sum = sum + mac_out[i];
        end
    end
    assign result_out = sum;
endmodule

// Step 5: Implement the output logic
module output_logic #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input [DATA_W+GAIN_W-1:0] data_in,
    output [DATA_W+GAIN_W-1:0] data_out
);
    assign data_out = data_in;
endmodule

// Step 6: Implement the power gating logic
module power_gating #(
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output enable
);
    reg enable_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            enable_reg <= 0;
        end else begin
            enable_reg <= 1;
        end
    end
    assign enable = enable_reg;
endmodule

// Step 7: Instantiate the shift-register tap chain and the convolution logic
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
    wire [DATA_W-1:0] tap_out [KERNEL_SIZE-1:0];
    wire [DATA_W-1:0] coeff_out [KERNEL_SIZE-1:0];
    wire [DATA_W+GAIN_W-1:0] conv_out;
    reg valid_out_reg;
    shift_register #(.DATA_W(DATA_W), .KERNEL_SIZE(KERNEL_SIZE)) u_shift_register (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .tap_out(tap_out)
    );
    coefficient_loader #(.KERNEL_SIZE(KERNEL_SIZE), .DATA_W(DATA_W)) u_coefficient_loader (
        .clk(clk),
        .rst(rst),
        .coeff_in({{DATA_W{1'b0}}, {DATA_W{1'b1}}, {DATA_W{1'b1}}, {DATA_W{1'b1}}, {DATA_W{1'b1}}}), // Example coefficients
        .coeff_out(coeff_out)
    );
    convolution #(.DATA_W(DATA_W), .GAIN_W(GAIN_W), .KERNEL_SIZE(KERNEL_SIZE)) u_convolution (
        .tap_in(tap_out),
        .coeff_in(coeff_out),
        .result_out(conv_out)
    );
    output_logic #(.DATA_W(DATA_W), .GAIN_W(GAIN_W)) u_output_logic (
        .data_in(conv_out),
        .data_out(data_out)
    );
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 0;
        end else if (valid_in) begin
            valid_out_reg <= 1;
        end else begin
            valid_out_reg <= valid_out_reg;
        end
    end
    assign valid_out = valid_out_reg;
endmodule