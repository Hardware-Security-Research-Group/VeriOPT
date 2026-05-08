// Define the module and parameters
module bandpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Declare registers and wires
reg [DATA_W+GAIN_W-1:0] data_out_reg; // Fix: declared data_out_reg as a reg
reg [DATA_W-1:0] data_in_delayed [0:TAP_CNT-1]; // Fix: declared data_in_delayed as an array of regs
reg [DATA_W+GAIN_W-1:0] product [0:TAP_CNT-1]; // Fix: declared product as an array of regs
reg [DATA_W+GAIN_W-1:0] COEFFS [0:TAP_CNT-1]; // Fix: declared COEFFS as an array of regs

// Initialize coefficients
initial begin
    // Fix: initialized coefficients with some values
    for (int i = 0; i < TAP_CNT; i++) begin
        COEFFS[i] = i;
    end
end

// Implement the convolution operation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: reset the filter when rst is high
        for (int i = 0; i < TAP_CNT; i++) begin
            data_in_delayed[i] <= 0;
        end
        data_out_reg <= 0;
    end else begin
        // Fix: shift the input data
        for (int i = TAP_CNT-1; i > 0; i--) begin
            data_in_delayed[i] <= data_in_delayed[i-1];
        end
        data_in_delayed[0] <= data_in;

        // Fix: calculate the product of the input data and coefficients
        for (int i = 0; i < TAP_CNT; i++) begin
            product[i] <= data_in_delayed[i] * COEFFS[i];
        end

        // Fix: calculate the sum of the products
        data_out_reg <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            data_out_reg <= data_out_reg + product[i];
        end
    end
end

// Implement the valid signal generation
always @(posedge clk) begin
    // Fix: set valid_out to 1 when valid_in is 1
    if (valid_in) begin
        valid_out <= 1;
    end else begin
        // Fix: set valid_out to 0 when valid_in is 0
        valid_out <= 0;
    end
end

// Assign output
assign data_out = data_out_reg; // Fix: assigned data_out to data_out_reg

endmodule