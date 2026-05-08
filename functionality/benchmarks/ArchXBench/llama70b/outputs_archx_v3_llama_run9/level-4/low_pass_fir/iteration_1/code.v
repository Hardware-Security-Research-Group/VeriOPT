// Step 1: Define the module and its parameters
module lowpass_fir #(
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

// Step 2: Implement the coefficient storage
// Using a ROM to store the coefficients
reg [DATA_W+GAIN_W-1:0] coeffs[TAP_CNT];
integer i;
initial begin
    // Initialize the coefficients
    for (i = 0; i < TAP_CNT; i++) begin
        coeffs[i] = (i < TAP_CNT/2) ? {DATA_W+GAIN_W-1{1'b1}} : {DATA_W+GAIN_W-1{1'b0}};
    end
end

// Step 3: Design the tap chain
reg [DATA_W-1:0] tap_chain[TAP_CNT-1:0];
integer j;
always @(posedge clk) begin
    // Step 3a: Shift the tap chain on every clock cycle
    if (rst) begin
        for (j = 0; j < TAP_CNT-1; j++) begin
            // Fix: Initialize tap_chain with zeros
            tap_chain[j] <= {DATA_W{1'b0}};
        end
    end else if (valid_in) begin
        // Step 3b: Synchronize the tap chain with the input data
        // Fix: Use a for loop to shift the tap chain
        for (j = TAP_CNT-2; j >= 0; j--) begin
            tap_chain[j+1] <= tap_chain[j];
        end
        // Fix: Assign new value to tap_chain[0]
        tap_chain[0] <= data_in;
    end
end

// Step 4: Implement the parallel MAC
reg [DATA_W+GAIN_W-1:0] mac_out;
always @(posedge clk) begin
    // Step 4a: Perform the convolution operation using the parallel MAC
    if (rst) begin
        mac_out <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        mac_out <= {DATA_W+GAIN_W{1'b0}};
        for (j = 0; j < TAP_CNT; j++) begin
            // Step 4b: Synchronize the MAC operation with the clock
            mac_out <= mac_out + (tap_chain[j] * coeffs[j]);
        end
    end
end

// Step 5: Implement the output path
reg valid_out_reg;
reg [DATA_W+GAIN_W-1:0] data_out_reg;
always @(posedge clk) begin
    // Step 5a: Output the filtered sample
    if (rst) begin
        valid_out_reg <= 1'b0;
        data_out_reg <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        // Step 5b: Synchronize the output data with the output valid signal
        valid_out_reg <= (valid_in && (tap_chain[TAP_CNT-1] != {DATA_W{1'b0}}));
        data_out_reg <= mac_out;
    end
end

// Step 6: Implement the control logic
reg [TAP_CNT-1:0] latency_cnt;
always @(posedge clk) begin
    // Step 6a: Manage the input and output valid signals
    if (rst) begin
        latency_cnt <= {TAP_CNT{1'b0}};
    end else if (valid_in) begin
        latency_cnt <= latency_cnt + 1'b1;
    end
    // Step 6b: Use the latency counter to control the output valid signal
    if (latency_cnt == TAP_CNT-1) begin
        valid_out_reg <= 1'b1;
    end
end

// Step 7: Add optional features (if required)
// Implementing overflow or saturation logic for the MAC operation
reg [DATA_W+GAIN_W-1:0] overflow;
always @(posedge clk) begin
    // Step 7a: Check for overflow
    if (rst) begin
        overflow <= {DATA_W+GAIN_W{1'b0}};
    end else if (mac_out > {DATA_W+GAIN_W{1'b1}}) begin
        overflow <= {DATA_W+GAIN_W{1'b1}};
    end else begin
        overflow <= {DATA_W+GAIN_W{1'b0}};
    end
end

// Implementing rounding logic for the output data
reg [DATA_W+GAIN_W-1:0] round_out;
always @(posedge clk) begin
    // Step 7b: Round the output data
    if (rst) begin
        round_out <= {DATA_W+GAIN_W{1'b0}};
    end else begin
        round_out <= data_out_reg + {DATA_W+GAIN_W{1'b1}};
    end
end

// Handle the case where the input data is not valid
reg invalid_in;
always @(posedge clk) begin
    // Step 8a: Check for invalid input data
    if (rst) begin
        invalid_in <= 1'b0;
    end else if (!valid_in) begin
        invalid_in <= 1'b1;
    end else begin
        invalid_in <= 1'b0;
    end
end

// Handle the case where the tap chain is not fully filled
reg not_filled;
always @(posedge clk) begin
    // Step 8b: Check if the tap chain is not fully filled
    if (rst) begin
        not_filled <= 1'b1;
    end else if (latency_cnt < TAP_CNT-1) begin
        not_filled <= 1'b1;
    end else begin
        not_filled <= 1'b0;
    end
end

assign valid_out = valid_out_reg;
assign data_out = (overflow) ? {DATA_W+GAIN_W{1'b1}} : round_out;

endmodule