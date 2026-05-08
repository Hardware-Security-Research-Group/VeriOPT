// Module Declaration and Input/Output Ports
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output [15:0] mul_out
);

// Input Control
reg mul_en_out_reg; // Register to store the input enable signal
always @(posedge clk or negedge rst_n) begin
    // Reset logic for input control register
    if (~rst_n) begin
        mul_en_out_reg <= 1'b0;
    end else begin
        // Update input control register on the positive edge of the clock signal
        mul_en_out_reg <= mul_en_in;
    end
end
// Output enable signal
assign mul_en_out = mul_en_out_reg;

// Input Registers
reg [7:0] mul_a_reg; // Register to store the input multiplicand
reg [7:0] mul_b_reg; // Register to store the input multiplier
always @(posedge clk or negedge rst_n) begin
    // Reset logic for input registers
    if (~rst_n) begin
        mul_a_reg <= 8'd0;
        mul_b_reg <= 8'd0;
    end else if (mul_en_in) begin
        // Update input registers on the positive edge of the clock signal
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end
end

// Partial Product Generation
reg [15:0] mul_out_reg; // Register to store the final product
always @(posedge clk) begin
    // Multiply the input values using a shift-and-add algorithm
    if (mul_en_out_reg) begin
        // Initialize the output to zero
        mul_out_reg <= 16'd0;
        // Shift and add
        for (int i = 0; i < 8; i++) begin
            if (mul_b_reg[i]) begin
                // Check for overflow or underflow conditions
                if ((mul_out_reg + (mul_a_reg << i)) > 16'd65535) begin
                    mul_out_reg <= 16'd65535; // Handle overflow condition
                end else if ((mul_out_reg + (mul_a_reg << i)) < 16'd0) begin
                    mul_out_reg <= 16'd0; // Handle underflow condition
                end else begin
                    mul_out_reg <= mul_out_reg + (mul_a_reg << i);
                end
            end
        end
    end
end

// Assign output
assign mul_out = mul_out_reg;

// Add a delay to the output to account for pipelining latency
reg [15:0] mul_out_delayed;
always @(posedge clk) begin
    mul_out_delayed <= mul_out_reg;
end
assign mul_out = mul_out_delayed;

// Add a flag to indicate when the output is valid
reg output_valid;
always @(posedge clk) begin
    if (mul_en_out_reg) begin
        output_valid <= 1'b1;
    end else begin
        output_valid <= 1'b0;
    end
end
assign mul_en_out = output_valid;

endmodule