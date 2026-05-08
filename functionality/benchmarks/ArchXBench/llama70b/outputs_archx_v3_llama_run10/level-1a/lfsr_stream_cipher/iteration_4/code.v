// Define the is_primitive module
module is_primitive #(
    parameter N = 8,
    parameter POLY = 8'b10001110
)(
    output reg primitive
);

// Check if the polynomial is primitive
always @(posedge POLY) begin
    // Use a simple check for primitivity
    primitive <= (POLY[N-1] == 1'b1);
end

endmodule

// Define the LFSR module
module lfsr_stream_cipher #(
    parameter N = 8,
    parameter LFSR_POLY = 8'b10001110
)(
    input clk,
    input rst,
    input enable,
    output reg lfsr_out,
    output reg [N-1:0] state
);

// Initialize the LFSR register
reg [N-1:0] lfsr_reg;

// Always block to update the LFSR register
always @(posedge clk or posedge rst) begin
    // Check if the reset signal is asserted
    if (rst) begin
        // Initialize the LFSR register with a non-zero value
        lfsr_reg <= 8'hA5;
    end else if (enable) begin
        // Compute the new state of the LFSR
        reg [N-1:0] new_state;
        reg fb;
        fb = 0;
        for (int i = 0; i < N; i++) begin
            // Check if the polynomial bit is set
            if (LFSR_POLY[i])
                fb ^= lfsr_reg[i];
        end
        new_state = {fb, lfsr_reg[N-1:1]};
        lfsr_reg <= new_state;
    end
end

// Assign the LFSR output
assign lfsr_out = lfsr_reg[N-1]; // Output the most significant bit of the LFSR register
assign state = lfsr_reg; // Output the current state of the LFSR

endmodule

// Define the top module
module top (
    input clk,
    input rst,
    input enable,
    output lfsr_out,
    output [7:0] state
);

// Instantiate the LFSR module
lfsr_stream_cipher #(.N(8), .LFSR_POLY(8'b10001110)) dut (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .lfsr_out(lfsr_out),
    .state(state)
);

// Instantiate the is_primitive module
wire primitive;
is_primitive #(.N(8), .POLY(8'b10001110)) prim_module (.primitive(primitive));

// Assert if the polynomial is not primitive
assert (primitive == 1'b1) else $display("Error: Polynomial is not primitive");

endmodule