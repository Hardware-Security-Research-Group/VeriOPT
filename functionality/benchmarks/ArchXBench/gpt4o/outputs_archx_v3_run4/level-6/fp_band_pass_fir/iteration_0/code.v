`timescale 1ns/1ps

// Pipelined IEEE-754 multiplier module
module pipelined_multiplier (
    input clk,
    input [31:0] a, // First operand
    input [31:0] b, // Second operand
    output reg [31:0] result
);
    // Internal registers for pipelining
    reg [31:0] stage1_a, stage1_b;
    reg [31:0] stage2_result;
    
    always @(posedge clk) begin
        // Stage 1: Register inputs
        stage1_a <= a;
        stage1_b <= b;
        
        // Stage 2: Compute multiplication
        stage2_result <= stage1_a * stage1_b; // Assuming synthesis tool handles IEEE-754
    end
    
    always @(posedge clk) begin
        // Output stage
        result <= stage2_result;
    end
endmodule

// Pipelined IEEE-754 adder module
module pipelined_adder (
    input clk,
    input [31:0] a,
    input [31:0] b,
    output reg [31:0] result
);
    // Internal registers for pipelining
    reg [31:0] stage1_a, stage1_b;
    reg [31:0] stage2_result;
    
    always @(posedge clk) begin
        // Stage 1: Register inputs
        stage1_a <= a;
        stage1_b <= b;
        
        // Stage 2: Compute addition
        stage2_result <= stage1_a + stage1_b; // Assuming synthesis tool handles IEEE-754
    end
    
    always @(posedge clk) begin
        // Output stage
        result <= stage2_result;
    end
endmodule

module fp_bandpass_fir #(
    parameter TAP_CNT = 63,
    parameter PIPE_DEPTH = 2
) (
    input clk,
    input rst,
    input valid_in,
    input [31:0] data_in, // IEEE-754 float, hex
    input [31:0] coeffs_mem [0:TAP_CNT-1], // Preloaded coefficients
    output reg valid_out,
    output reg [31:0] data_out // IEEE-754 float, hex
);

    // Step 2: Declare shift register for sample storage
    reg [31:0] shift_reg [0:TAP_CNT-1];
    integer i;
    
    // Step 3: Declare wires for multiplication results
    wire [31:0] mult_result [0:TAP_CNT-1];
    
    // Step 4: Declare wire for adder tree result
    wire [31:0] adder_tree_result;
    
    // Step 5: Counter for valid output determination
    reg [7:0] counter;
    
    // Instantiate multipliers for each tap
    genvar j;
    generate
        for (j = 0; j < TAP_CNT; j = j + 1) begin : mult_gen
            pipelined_multiplier mult (
                .clk(clk),
                .a(shift_reg[j]),
                .b(coeffs_mem[j]),
                .result(mult_result[j])
            );
        end
    endgenerate

    // Balanced adder tree implementation
    reg [31:0] adder_stage_1 [0:TAP_CNT/2-1];
    reg [31:0] adder_stage_2 [0:TAP_CNT/4-1];
    reg [31:0] adder_stage_3 [0:TAP_CNT/8-1];
    reg [31:0] adder_stage_4;

    always @(posedge clk) begin
        for (j = 0; j < TAP_CNT/2; j = j + 1) begin
            adder_stage_1[j] <= mult_result[2*j] + mult_result[2*j+1];
        end

        for (j = 0; j < TAP_CNT/4; j = j + 1) begin
            adder_stage_2[j] <= adder_stage_1[2*j] + adder_stage_1[2*j+1];
        end

        for (j = 0; j < TAP_CNT/8; j = j + 1) begin
            adder_stage_3[j] <= adder_stage_2[2*j] + adder_stage_2[2*j+1];
        end

        adder_stage_4 <= adder_stage_3[0] + adder_stage_3[1];
    end
    
    assign adder_tree_result = adder_stage_4;

    // Step 2: Shift register logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset shift register
            for (i = 0; i < TAP_CNT; i = i + 1) begin
                shift_reg[i] <= 32'b0; // Zero-extension
            end
            counter <= 0;
            valid_out <= 0;
        end else begin
            if (valid_in) begin
                // Shift data through the register
                for (i = TAP_CNT-1; i > 0; i = i - 1) begin
                    shift_reg[i] <= shift_reg[i-1];
                end
                shift_reg[0] <= data_in;
                
                // Increment counter
                counter <= counter + 1;
                
                // Determine valid_out
                if (counter >= TAP_CNT - 1 + PIPE_DEPTH) begin
                    valid_out <= 1;
                end else begin
                    valid_out <= 0;
                end
            end
        end
    end

    // Step 6: Output assignment
    always @(posedge clk) begin
        if (valid_out) begin
            data_out <= adder_tree_result;
        end
    end

endmodule