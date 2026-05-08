// Define the full adder module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Implement the full adder logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Define the adder_pipe_64bit module
module adder_pipe_64bit#(
    parameter WIDTH = 64
)(
    input clk,
    input rst_n,
    input i_en,
    input [WIDTH-1:0] adda,
    input [WIDTH-1:0] addb,
    output [WIDTH:0] result,
    output o_en
);

// Step 1: Declare the module and its ports
// (Already done above)

// Step 2: Define the internal signals and registers
reg [WIDTH-1:0] adda_reg;
reg [WIDTH-1:0] addb_reg;
reg [0:0] carry_reg [7:0];
reg [7:0] sum_reg [7:0];
reg i_en_reg;
reg o_en_reg;
reg o_en_delay1;
reg o_en_delay2;

// Step 3: Implement the pipeline stages
// Implementing the pipeline stages using a series of full adders
wire [7:0] sum_wires [7:0];
wire [0:0] carry_wires [7:0];
reg [7:0] pipeline_reg [7:0];

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the registers
        adda_reg <= 0;
        addb_reg <= 0;
        for (int i = 0; i < 8; i++) begin
            carry_reg[i] <= 0;
            sum_reg[i] <= 0;
            pipeline_reg[i] <= 0;
        end
        i_en_reg <= 0;
        o_en_reg <= 0;
        o_en_delay1 <= 0;
        o_en_delay2 <= 0;
    end else begin
        // Store the input operands
        adda_reg <= adda;
        addb_reg <= addb;
        
        // Store the input enable signal
        i_en_reg <= i_en;
        
        // Pipeline stage 1: Add the least significant bits
        sum_wires[0] = adda_reg[7:0] + addb_reg[7:0];
        carry_wires[0] = (adda_reg[7:0] & addb_reg[7:0]) | (adda_reg[7:0] & {8{1'b0}}) | (addb_reg[7:0] & {8{1'b0}});
        
        // Pipeline stage 2: Add the next 8 bits
        sum_wires[1] = {adda_reg[15:8], 8'b0} + {addb_reg[15:8], 8'b0} + {8'b0, carry_wires[0]};
        carry_wires[1] = ({adda_reg[15:8], 8'b0} & {addb_reg[15:8], 8'b0}) | ({adda_reg[15:8], 8'b0} & {8'b0, carry_wires[0]}) | ({addb_reg[15:8], 8'b0} & {8'b0, carry_wires[0]});
        
        // Pipeline stage 3: Add the next 8 bits
        sum_wires[2] = {adda_reg[23:16], 8'b0} + {addb_reg[23:16], 8'b0} + {8'b0, carry_wires[1]};
        carry_wires[2] = ({adda_reg[23:16], 8'b0} & {addb_reg[23:16], 8'b0}) | ({adda_reg[23:16], 8'b0} & {8'b0, carry_wires[1]}) | ({addb_reg[23:16], 8'b0} & {8'b0, carry_wires[1]});
        
        // Pipeline stage 4: Add the next 8 bits
        sum_wires[3] = {adda_reg[31:24], 8'b0} + {addb_reg[31:24], 8'b0} + {8'b0, carry_wires[2]};
        carry_wires[3] = ({adda_reg[31:24], 8'b0} & {addb_reg[31:24], 8'b0}) | ({adda_reg[31:24], 8'b0} & {8'b0, carry_wires[2]}) | ({addb_reg[31:24], 8'b0} & {8'b0, carry_wires[2]});
        
        // Pipeline stage 5: Add the next 8 bits
        sum_wires[4] = {adda_reg[39:32], 8'b0} + {addb_reg[39:32], 8'b0} + {8'b0, carry_wires[3]};
        carry_wires[4] = ({adda_reg[39:32], 8'b0} & {addb_reg[39:32], 8'b0}) | ({adda_reg[39:32], 8'b0} & {8'b0, carry_wires[3]}) | ({addb_reg[39:32], 8'b0} & {8'b0, carry_wires[3]});
        
        // Pipeline stage 6: Add the next 8 bits
        sum_wires[5] = {adda_reg[47:40], 8'b0} + {addb_reg[47:40], 8'b0} + {8'b0, carry_wires[4]};
        carry_wires[5] = ({adda_reg[47:40], 8'b0} & {addb_reg[47:40], 8'b0}) | ({adda_reg[47:40], 8'b0} & {8'b0, carry_wires[4]}) | ({addb_reg[47:40], 8'b0} & {8'b0, carry_wires[4]});
        
        // Pipeline stage 7: Add the next 8 bits
        sum_wires[6] = {adda_reg[55:48], 8'b0} + {addb_reg[55:48], 8'b0} + {8'b0, carry_wires[5]};
        carry_wires[6] = ({adda_reg[55:48], 8'b0} & {addb_reg[55:48], 8'b0}) | ({adda_reg[55:48], 8'b0} & {8'b0, carry_wires[5]}) | ({addb_reg[55:48], 8'b0} & {8'b0, carry_wires[5]});
        
        // Pipeline stage 8: Add the most significant bits
        sum_wires[7] = {adda_reg[63:56], 8'b0} + {addb_reg[63:56], 8'b0} + {8'b0, carry_wires[6]};
        carry_wires[7] = ({adda_reg[63:56], 8'b0} & {addb_reg[63:56], 8'b0}) | ({adda_reg[63:56], 8'b0} & {8'b0, carry_wires[6]}) | ({addb_reg[63:56], 8'b0} & {8'b0, carry_wires[6]});
        
        // Update the pipeline registers
        for (int i = 0; i < 8; i++) begin
            pipeline_reg[i] <= sum_wires[i][7:0];
            carry_reg[i] <= carry_wires[i];
        end
        
        // Fix: Add delay to the o_en signal
        o_en_delay1 <= i_en_reg;
        o_en_delay2 <= o_en_delay1;
        o_en_reg <= o_en_delay2;
    end
end

// Step 4: Synchronize the input enable signal
// (Already done in the always block above)

// Step 5: Update the output enable signal
// (Already done in the always block above)

// Step 6: Implement the ripple carry adder
// (Already done in the always block above)

// Step 7: Assign the output signals
// Fix: Assign the result signal correctly
assign result = {carry_reg[7], pipeline_reg[7][7:0], pipeline_reg[6][7:0], pipeline_reg[5][7:0], pipeline_reg[4][7:0], pipeline_reg[3][7:0], pipeline_reg[2][7:0], pipeline_reg[1][7:0], pipeline_reg[0][7:0]};
assign o_en = o_en_reg;

// Fix: Remove the STG_WIDTH parameter
// (Already done in the module declaration)

endmodule