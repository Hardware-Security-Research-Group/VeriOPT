// Step 3: Implement the pipelined multiplier
module fp_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
    // Implement the pipelined multiplier
    reg [31:0] a_reg, b_reg;
    reg [31:0] result_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            a_reg <= 32'd0;
            b_reg <= 32'd0;
            result_reg <= 32'd0;
        end else begin
            a_reg <= a;
            b_reg <= b;
            result_reg <= a_reg * b_reg;
        end
    end
    assign result = result_reg;
endmodule

// Step 4: Implement the pipelined adder tree
module fp_adder_tree(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    output [31:0] result
);
    // Implement the pipelined adder tree
    reg [31:0] a_reg, b_reg;
    reg [31:0] result_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            a_reg <= 32'd0;
            b_reg <= 32'd0;
            result_reg <= 32'd0;
        end else begin
            a_reg <= a;
            b_reg <= b;
            result_reg <= a_reg + b_reg;
        end
    end
    assign result = result_reg;
endmodule

// Step 1: Define the module and parameters
module fp_bandpass_fir #(
    parameter TAP_CNT = 63,
    parameter PIPE_DEPTH = 2
) (
    input clk,
    input rst,
    input valid_in,
    input [31:0] data_in,
    input load_coeff, // New input port to load coefficients
    input [5:0] coeff_addr, // New input port to select coefficient address
    input [31:0] coeff_data, // New input port to load coefficient data
    output valid_out,
    output [31:0] data_out
);
    // Step 2: Implement the shift register for storing samples
    reg [31:0] samples [0:TAP_CNT-1];
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                samples[i] <= 32'd0;
            end
        end else if (valid_in) begin
            for (int i = TAP_CNT-1; i > 0; i--) begin
                samples[i] <= samples[i-1];
            end
            samples[0] <= data_in;
        end else begin
            for (int i = 0; i < TAP_CNT; i++) begin
                samples[i] <= samples[i];
            end
        end
    end
    
    // Step 5: Implement the coefficient memory
    reg [31:0] coeffs [0:TAP_CNT-1]; // Coefficient memory
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                coeffs[i] <= 32'd0;
            end
        end else if (load_coeff) begin
            // Load coefficient data into coefficient memory
            coeffs[coeff_addr] <= coeff_data;
        end
    end
    
    // Step 6: Implement the filtering logic
    wire [31:0] products [0:TAP_CNT-1];
    genvar i;
    generate
        for (i = 0; i < TAP_CNT; i++) begin
            fp_multiplier mult(
                .clk(clk),
                .rst(rst),
                .a(samples[i]),
                .b(coeffs[i]), // Use coefficient from coefficient memory
                .result(products[i])
            );
        end
    endgenerate
    
    // Step 4: Implement the pipelined adder tree
    wire [31:0] sum;
    fp_adder_tree adder_tree(
        .clk(clk),
        .rst(rst),
        .a(products[0]),
        .b(products[1]),
        .result(sum)
    );
    genvar j;
    generate
        for (j = 2; j < TAP_CNT; j++) begin
            fp_adder_tree adder(
                .clk(clk),
                .rst(rst),
                .a(sum),
                .b(products[j]),
                .result(sum)
            );
        end
    endgenerate
    
    // Step 7: Implement the valid_out logic
    reg valid_out_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            valid_out_reg <= 1'b0;
        end else if (valid_in && (samples[TAP_CNT-1] != 32'd0)) begin
            valid_out_reg <= 1'b1;
        end else begin
            valid_out_reg <= valid_out_reg;
        end
    end
    
    // Step 8: Implement the zero-extension logic
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                samples[i] <= 32'd0;
            end
        end else if (valid_in && (samples[TAP_CNT-1] == 32'd0)) begin
            samples[TAP_CNT-1] <= 32'd0;
        end
    end
    
    // Step 9: Implement the runtime coefficient update bus (optional)
    // Implement the runtime coefficient update bus
    reg [31:0] coeff_update [0:TAP_CNT-1];
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < TAP_CNT; i++) begin
                coeff_update[i] <= 32'd0;
            end
        end else if (load_coeff) begin
            // Update coefficients in real-time
            coeff_update[coeff_addr] <= coeff_data;
        end
    end
    
    // Step 10: Implement the parameterizable multiplier/adder pipeline depth (optional)
    // Implement the parameterizable multiplier/adder pipeline depth
    reg [31:0] mult_pipe [0:PIPE_DEPTH-1];
    reg [31:0] add_pipe [0:PIPE_DEPTH-1];
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (int i = 0; i < PIPE_DEPTH; i++) begin
                mult_pipe[i] <= 32'd0;
                add_pipe[i] <= 32'd0;
            end
        end else begin
            for (int i = PIPE_DEPTH-1; i > 0; i--) begin
                mult_pipe[i] <= mult_pipe[i-1];
                add_pipe[i] <= add_pipe[i-1];
            end
            mult_pipe[0] <= sum;
            add_pipe[0] <= sum;
        end
    end
    
    // Step 11: Implement the ability to bypass filter (UNITY_GAIN mode) (optional)
    // Implement the ability to bypass filter (UNITY_GAIN mode)
    reg unity_gain;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            unity_gain <= 1'b0;
        end else begin
            unity_gain <= valid_in;
        end
    end
    wire [31:0] bypass_data;
    assign bypass_data = unity_gain ? data_in : sum;
    
    assign valid_out = valid_out_reg;
    assign data_out = bypass_data;
endmodule