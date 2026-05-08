// Implementation of the tapped delay line
module tapped_delay_line #(parameter TAP_CNT = 31, parameter WIDTH = 32)
(
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [WIDTH-1:0]     data_in,
    output  [WIDTH-1:0]     data_out [0:TAP_CNT-1]
);
    reg [WIDTH-1:0] delay_line [0:TAP_CNT-1];

    // Step 1: Tapped Delay Line Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                delay_line[i] <= 0;
            end
        end else if (valid_in) begin
            for (int i = TAP_CNT-1; i > 0; i--) begin
                delay_line[i] <= delay_line[i-1];
            end
            delay_line[0] <= data_in;
        end
    end

    // Step 5: Zero-Extension and Initialization
    assign data_out = delay_line;

endmodule

// Implementation of the pipelined multiplier
module pipelined_multiplier #(parameter PIPE_DEPTH = 2, parameter WIDTH = 32)
(
    input                   clk,
    input                   rst,
    input   [WIDTH-1:0]     data_in1,
    input   [WIDTH-1:0]     data_in2,
    output  [WIDTH-1:0]     data_out
);
    reg [WIDTH-1:0] multiplier_output [0:PIPE_DEPTH-1];

    // Step 3: Sample Multiplication and Accumulation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < PIPE_DEPTH; i++) begin
                multiplier_output[i] <= 0;
            end
        end else begin
            multiplier_output[0] <= data_in1 * data_in2;
            for (int i = 1; i < PIPE_DEPTH; i++) begin
                multiplier_output[i] <= multiplier_output[i-1];
            end
        end
    end

    // Step 4: Pipelined Adder Tree Implementation
    assign data_out = multiplier_output[PIPE_DEPTH-1];

endmodule

// Implementation of the pipelined adder tree
module pipelined_adder_tree #(parameter PIPE_DEPTH = 2, parameter WIDTH = 32)
(
    input                   clk,
    input                   rst,
    input   [WIDTH-1:0]     data_in1,
    input   [WIDTH-1:0]     data_in2,
    output  [WIDTH-1:0]     data_out
);
    reg [WIDTH-1:0] adder_tree_output [0:PIPE_DEPTH-1];

    // Step 4: Pipelined Adder Tree Implementation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < PIPE_DEPTH; i++) begin
                adder_tree_output[i] <= 0;
            end
        end else begin
            adder_tree_output[0] <= data_in1 + data_in2;
            for (int i = 1; i < PIPE_DEPTH; i++) begin
                adder_tree_output[i] <= adder_tree_output[i-1];
            end
        end
    end

    assign data_out = adder_tree_output[PIPE_DEPTH-1];

endmodule

// Implementation of the fp_highpass_fir module
module fp_highpass_fir #(
    parameter TAP_CNT    = 31,
    parameter PIPE_DEPTH = 2
) (
    input                   clk,
    input                   rst,
    input                   valid_in,
    input   [31:0]          data_in,
    output                  valid_out,
    output  [31:0]          data_out
);
    // Fix 1: Initialize coefficients array using a parameter
    parameter [31:0] COEFFICIENTS [0:TAP_CNT-1] = '{32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0};
    reg [31:0] coefficients [0:TAP_CNT-1];
    reg [31:0] tapped_delay_line_outputs [0:TAP_CNT-1];
    reg [31:0] multiplier_outputs [0:TAP_CNT-1];
    reg [31:0] adder_tree_output;

    // Fix 2: Use a separate variable for tapped delay line outputs
    tapped_delay_line #(.TAP_CNT(TAP_CNT), .WIDTH(32)) tapped_delay_line_inst (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .data_in(data_in),
        .data_out(tapped_delay_line_outputs)
    );

    // Fix 3: Use a separate variable for multiplier outputs
    for (genvar i = 0; i < TAP_CNT; i++) begin
        pipelined_multiplier #(.PIPE_DEPTH(PIPE_DEPTH), .WIDTH(32)) pipelined_multiplier_inst (
            .clk(clk),
            .rst(rst),
            .data_in1(tapped_delay_line_outputs[i]),
            .data_in2(coefficients[i]),
            .data_out(multiplier_outputs[i])
        );
    end

    // Fix 4: Use a pipelined adder tree to sum the multiplier outputs
    reg [31:0] adder_tree_output_temp;
    pipelined_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH), .WIDTH(32)) pipelined_adder_tree_inst (
        .clk(clk),
        .rst(rst),
        .data_in1(multiplier_outputs[0]),
        .data_in2(multiplier_outputs[1]),
        .data_out(adder_tree_output_temp)
    );

    // Fix 5: Fix the port expression width mismatch
    for (genvar i = 2; i < TAP_CNT; i++) begin
        pipelined_adder_tree #(.PIPE_DEPTH(PIPE_DEPTH), .WIDTH(32)) pipelined_adder_tree_inst_add (
            .clk(clk),
            .rst(rst),
            .data_in1(adder_tree_output_temp),
            .data_in2(multiplier_outputs[i]),
            .data_out(adder_tree_output_temp)
        );
    end

    // Fix 6: Fix the array index error
    assign adder_tree_output = adder_tree_output_temp;

    // Fix 7: Fix the unresolved net/uwire error
    assign valid_out = (tapped_delay_line_outputs[0] != 0);

    // Fix 8: Fix the output port expression error
    assign data_out = adder_tree_output;

    // Fix 9: Initialize coefficients array
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                coefficients[i] <= COEFFICIENTS[i];
            end
        end
    end

endmodule