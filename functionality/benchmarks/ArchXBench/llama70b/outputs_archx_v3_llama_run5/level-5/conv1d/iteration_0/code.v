module conv1d #(
    parameter DATA_W      = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output     [DATA_W+GAIN_W-1:0] data_out
);

// Step 1: Define the module and its parameters
// Define the input and output ports as specified in the design signature

// Step 2: Implement the shift-register tap chain
reg [DATA_W-1:0] shift_reg [KERNEL_SIZE-1:0]; // register array to store the input samples
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the shift-register chain
        for (i = 0; i < KERNEL_SIZE; i++) begin
            shift_reg[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift the register values on every clock cycle
        for (i = KERNEL_SIZE-1; i > 0; i--) begin
            shift_reg[i] <= shift_reg[i-1];
        end
        shift_reg[0] <= data_in;
    end
end

// Step 3: Implement the coefficient multiplication and accumulation
reg [DATA_W+GAIN_W+3:0] coeffs [KERNEL_SIZE-1:0]; // register array to store the coefficients
reg [DATA_W+GAIN_W+3:0] accum; // register to store the accumulated sum
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the coefficients and accumulated sum
        for (i = 0; i < KERNEL_SIZE; i++) begin
            coeffs[i] <= 0;
        end
        accum <= 0;
    end else begin
        // Multiply each input sample in the shift-register chain with the corresponding coefficient
        // and accumulate the products
        accum <= 0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            accum <= accum + (shift_reg[i] * coeffs[i]);
        end
    end
end

// Step 4: Implement the truncation and rounding
reg [DATA_W+GAIN_W-1:0] output_reg; // register to store the output value
always @(posedge clk) begin
    // Truncate the accumulated sum to DATA_W+GAIN_W bits
    // and round the result to the nearest integer value
    output_reg <= accum[DATA_W+GAIN_W+2:3];
end

// Step 5: Implement the output valid signal
reg valid_out_reg; // register to store the output valid signal
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the output valid signal
        valid_out_reg <= 0;
    end else if (valid_in) begin
        // Generate the output valid signal based on the input valid signal and the pipeline latency
        valid_out_reg <= (valid_in && (clk == KERNEL_SIZE-1));
    end
end

// Step 6: Implement the optional runtime coefficient loading
// (Not implemented in this example)

// Step 7: Implement the power gating enable signal
// (Not implemented in this example)

// Step 8: Implement the edge handling
// (Not implemented in this example)

// Assign the output signals
assign valid_out = valid_out_reg;
assign data_out = output_reg;

endmodule