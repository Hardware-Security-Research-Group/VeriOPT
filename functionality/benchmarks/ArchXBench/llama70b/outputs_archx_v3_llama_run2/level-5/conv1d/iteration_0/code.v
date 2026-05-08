// Step 1: Define the module and its parameters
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

// Step 2: Implement the shift-register tap chain
// Implement the shift-register tap chain of length KERNEL_SIZE
reg [DATA_W-1:0] tap_chain [KERNEL_SIZE-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain to zero
        for (i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= {DATA_W{1'b0}};
        end
    end else if (valid_in) begin
        // Shift the samples through the chain
        for (i = KERNEL_SIZE-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end else begin
        // Do not update the tap chain if valid_in is not asserted
        for (i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= tap_chain[i];
        end
    end
end

// Step 3: Define the coefficients and their loading
// Define the coefficients for the 1D kernel
reg [DATA_W+GAIN_W-1:0] coefficients [KERNEL_SIZE-1:0];
// Implement the runtime coefficient loading interface
input [DATA_W+GAIN_W-1:0] coeff_in;
input [2:0] coeff_addr;
input coeff_valid;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the coefficients to default values
        for (i = 0; i < KERNEL_SIZE; i++) begin
            coefficients[i] <= {DATA_W+GAIN_W{1'b0}};
        end
    end else if (coeff_valid) begin
        // Load the coefficients at runtime
        coefficients[coeff_addr] <= coeff_in;
    end
end

// Step 4: Implement the multiply-accumulate operation
// Implement the multiply-accumulate operation
reg [DATA_W+GAIN_W+3:0] accumulator;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the accumulator to zero
        accumulator <= {DATA_W+GAIN_W+3{1'b0}};
    end else if (valid_in) begin
        // Multiply each input sample in the tap chain with the corresponding coefficient
        // and accumulate the results
        accumulator <= {DATA_W+GAIN_W+3{1'b0}};
        for (i = 0; i < KERNEL_SIZE; i++) begin
            accumulator <= accumulator + (tap_chain[i] * coefficients[i]);
        end
    end
end

// Step 5: Implement the edge handling logic
// Implement the edge handling logic
reg [DATA_W-1:0] edge_sample;
input [1:0] edge_mode; // 0: zero-padding, 1: mirror-padding, 2: wrap-around
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the edge sample to zero
        edge_sample <= {DATA_W{1'b0}};
    end else if (valid_in) begin
        // Handle the edges of the input stream
        case (edge_mode)
            2'b00: begin
                // Zero-padding
                edge_sample <= {DATA_W{1'b0}};
            end
            2'b01: begin
                // Mirror-padding
                edge_sample <= tap_chain[KERNEL_SIZE-1];
            end
            2'b10: begin
                // Wrap-around
                edge_sample <= tap_chain[0];
            end
        endcase
    end
end

// Step 6: Implement the output logic
// Implement the output logic
assign valid_out = valid_in;
assign data_out = accumulator[DATA_W+GAIN_W-1:0];

// Step 7: Implement the power gating logic
// Implement the power gating logic
input pg_enable;
reg pg_state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the power gating state to disabled
        pg_state <= 1'b0;
    end else if (pg_enable) begin
        // Enable power gating
        pg_state <= 1'b1;
    end else begin
        // Disable power gating
        pg_state <= 1'b0;
    end
end
// Power gating logic
// Not implemented in this example, but it should be connected to the pg_state signal

// Step 8: Implement the runtime coefficient loading interface
// Already implemented in Step 3

// Step 9: Implement the configuration interface
// Implement the configuration interface
input [2:0] config_addr;
input [DATA_W+GAIN_W-1:0] config_data;
input config_valid;
reg [DATA_W+GAIN_W-1:0] config_reg [7:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the configuration registers to default values
        for (i = 0; i < 8; i++) begin
            config_reg[i] <= {DATA_W+GAIN_W{1'b0}};
        end
    end else if (config_valid) begin
        // Load the configuration data
        config_reg[config_addr] <= config_data;
    end
end
// Configuration logic
// Not implemented in this example, but it should be connected to the config_reg signal

// Step 10: Test and verify the module
// Not implemented in this example, but it should be done using a testbench

endmodule