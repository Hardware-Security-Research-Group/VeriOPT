// Define the adder_pipe_64bit module with parameters for data width and stage width
module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64,
    parameter STG_WIDTH = 4
)(
    input clk,
    input rst_n,
    input i_en,
    input [DATA_WIDTH-1:0] adda,
    input [DATA_WIDTH-1:0] addb,
    output [DATA_WIDTH:0] result,
    output o_en
);

// Define internal signals and registers
reg [DATA_WIDTH-1:0] a_reg, b_reg;
reg [DATA_WIDTH-1:0] sum_reg [STG_WIDTH-1:0];
reg carry_reg [STG_WIDTH-1:0];
reg i_en_reg, o_en_reg;

// Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Reset the registers
    if (!rst_n) begin
        a_reg <= 'd0;
        b_reg <= 'd0;
        for (int i = 0; i < STG_WIDTH; i++) begin
            sum_reg[i] <= 'd0;
            carry_reg[i] <= 1'd0;
        end
        i_en_reg <= 1'd0;
        o_en_reg <= 1'd0;
    end else begin
        // Pipeline stage 1
        if (i_en) begin
            a_reg <= adda;
            b_reg <= addb;
            sum_reg[0] <= a_reg[7:0] + b_reg[7:0];
            carry_reg[0] <= (a_reg[7:0] + b_reg[7:0]) > 255;
        end

        // Pipeline stage 2
        if (i_en) begin
            sum_reg[1] <= {a_reg[15:8], sum_reg[0][7:0]} + {b_reg[15:8], carry_reg[0]};
            carry_reg[1] <= ({a_reg[15:8], sum_reg[0][7:0]} + {b_reg[15:8], carry_reg[0]}) > 65535;
        end

        // Pipeline stage 3
        if (i_en) begin
            sum_reg[2] <= {a_reg[23:16], sum_reg[1][7:0]} + {b_reg[23:16], carry_reg[1]};
            carry_reg[2] <= ({a_reg[23:16], sum_reg[1][7:0]} + {b_reg[23:16], carry_reg[1]}) > 16777215;
        end

        // Pipeline stage 4
        if (i_en) begin
            sum_reg[3] <= {a_reg[31:24], sum_reg[2][7:0]} + {b_reg[31:24], carry_reg[2]};
            carry_reg[3] <= ({a_reg[31:24], sum_reg[2][7:0]} + {b_reg[31:24], carry_reg[2]}) > 4294967295;
        end

        // Update output enable signal
        i_en_reg <= i_en;
        o_en_reg <= i_en_reg && (carry_reg[3] == 1'd0);
    end
end

// Assign output signals
assign result = {carry_reg[3], sum_reg[3]};
assign o_en = o_en_reg;

endmodule