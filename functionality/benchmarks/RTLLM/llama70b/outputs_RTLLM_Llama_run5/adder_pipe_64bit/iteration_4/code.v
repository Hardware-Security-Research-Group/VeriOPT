// Define the adder_pipe_64bit module with parameters for data width and stage width
module adder_pipe_64bit #(
    parameter DATA_WIDTH = 64,
    parameter STG_WIDTH = 8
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
reg [7:0] sum_reg [STG_WIDTH-1:0];
reg [7:0] a_byte, b_byte;
reg [7:0] sum_byte;
reg carry_reg [STG_WIDTH-1:0];
reg i_en_reg, o_en_reg;

// Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Reset the registers
    if (!rst_n) begin
        a_reg <= 'd0;
        b_reg <= 'd0;
        // Fix 1: Use a loop to initialize all pipeline stages
        for (int i = 0; i < STG_WIDTH; i++) begin
            sum_reg[i] <= 'd0;
            carry_reg[i] <= 1'd0;
        end
        i_en_reg <= 1'd0;
        o_en_reg <= 1'd0;
    end else begin
        // Fix 2: Update the input registers when i_en is high
        if (i_en) begin
            a_reg <= adda;
            b_reg <= addb;
        end

        // Fix 3: Use a loop to update all pipeline stages
        for (int i = 0; i < STG_WIDTH; i++) begin
            if (i == 0) begin
                // Fix 4: Calculate the sum and carry for the first pipeline stage
                a_byte = a_reg[7:0];
                b_byte = b_reg[7:0];
                sum_byte = a_byte + b_byte;
                carry_reg[i] <= (a_byte + b_byte) > 255;
                sum_reg[i] <= sum_byte;
            end else begin
                // Fix 5: Calculate the sum and carry for the remaining pipeline stages
                a_byte = a_reg[(i+1)*8-1:(i)*8];
                b_byte = b_reg[(i+1)*8-1:(i)*8];
                sum_byte = a_byte + b_byte + carry_reg[i-1];
                carry_reg[i] <= (a_byte + b_byte + carry_reg[i-1]) > 255;
                sum_reg[i] <= sum_byte;
            end
        end

        // Fix 6: Update the output enable signal
        i_en_reg <= i_en;
        o_en_reg <= i_en_reg && (carry_reg[STG_WIDTH-1] == 1'd0);
    end
end

// Fix 7: Assign the result and output enable signals
reg [DATA_WIDTH-1:0] sum_reg_concat;
always @(*) begin
    sum_reg_concat = {sum_reg[7], sum_reg[6], sum_reg[5], sum_reg[4], sum_reg[3], sum_reg[2], sum_reg[1], sum_reg[0]};
end
assign result = {carry_reg[STG_WIDTH-1], sum_reg_concat};
assign o_en = o_en_reg;

endmodule