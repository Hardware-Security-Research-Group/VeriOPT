// Step 1: Define the module and its ports
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output [64:0] result,
    output o_en
);

// Step 2: Define the internal signals and registers
reg [63:0] a_reg, b_reg;
reg [63:0] sum_reg [3:0];
reg carry_reg [3:0];
reg i_en_reg, o_en_reg;

// Step 3: Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset the registers
    if (!rst_n) begin
        a_reg <= 64'd0;
        b_reg <= 64'd0;
        sum_reg[0] <= 64'd0;
        sum_reg[1] <= 64'd0;
        sum_reg[2] <= 64'd0;
        sum_reg[3] <= 64'd0;
        carry_reg[0] <= 1'd0;
        carry_reg[1] <= 1'd0;
        carry_reg[2] <= 1'd0;
        carry_reg[3] <= 1'd0;
        i_en_reg <= 1'd0;
        o_en_reg <= 1'd0;
    end else begin
        // Step 3b: Pipeline stage 1
        if (i_en) begin
            a_reg <= adda;
            b_reg <= addb;
            sum_reg[0] <= a_reg[7:0] + b_reg[7:0];
            carry_reg[0] <= (a_reg[7:0] + b_reg[7:0]) > 255;
        end

        // Step 3c: Pipeline stage 2
        if (i_en) begin
            sum_reg[1] <= {a_reg[15:8], sum_reg[0][7:0]} + {b_reg[15:8], carry_reg[0]};
            carry_reg[1] <= ({a_reg[15:8], sum_reg[0][7:0]} + {b_reg[15:8], carry_reg[0]}) > 65535;
        end

        // Step 3d: Pipeline stage 3
        if (i_en) begin
            sum_reg[2] <= {a_reg[23:16], sum_reg[1][7:0]} + {b_reg[23:16], carry_reg[1]};
            carry_reg[2] <= ({a_reg[23:16], sum_reg[1][7:0]} + {b_reg[23:16], carry_reg[1]}) > 16777215;
        end

        // Step 3e: Pipeline stage 4
        if (i_en) begin
            sum_reg[3] <= {a_reg[31:24], sum_reg[2][7:0]} + {b_reg[31:24], carry_reg[2]};
            carry_reg[3] <= ({a_reg[31:24], sum_reg[2][7:0]} + {b_reg[31:24], carry_reg[2]}) > 4294967295;
        end

        // Step 3f: Update output enable signal
        i_en_reg <= i_en;
        o_en_reg <= i_en_reg && (carry_reg[3] == 1'd0);
    end
end

// Step 4: Assign output signals
assign result = {carry_reg[3], sum_reg[3]};
assign o_en = o_en_reg;

endmodule