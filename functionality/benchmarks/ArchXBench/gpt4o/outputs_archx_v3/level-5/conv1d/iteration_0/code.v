// Define the module and its parameters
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

// Step 2: Design the shift-register tap chain
reg [DATA_W-1:0] tap_chain [KERNEL_SIZE-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the tap chain to zero on reset
        for (int i = 0; i < KERNEL_SIZE; i++) begin
            tap_chain[i] <= 'd0;
        end
    end else if (valid_in) begin
        // Shift the tap chain on valid input
        for (int i = KERNEL_SIZE-1; i > 0; i--) begin
            tap_chain[i] <= tap_chain[i-1];
        end
        tap_chain[0] <= data_in;
    end
end

// Step 3: Implement the multiplication and accumulation
reg [DATA_W+GAIN_W+3-1:0] accumulation;
reg [DATA_W+GAIN_W+3-1:0] temp;
reg [DATA_W-1:0] coefficients [KERNEL_SIZE-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the accumulation and coefficients to zero on reset
        accumulation <= 'd0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            coefficients[i] <= 'd0;
        end
    end else begin
        // Set the coefficients
        coefficients[0] <= 8'd1; // Example coefficient
        coefficients[1] <= 8'd2; // Example coefficient
        coefficients[2] <= 8'd3; // Example coefficient
        coefficients[3] <= 8'd4; // Example coefficient
        coefficients[4] <= 8'd5; // Example coefficient
        
        // Perform the multiplication and accumulation
        temp <= 'd0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            temp <= temp + (tap_chain[i] * coefficients[i]);
        end
        accumulation <= temp;
    end
end

// Step 4: Design the coefficient storage and loading
reg [DATA_W-1:0] coefficient_register [KERNEL_SIZE-1:0];
integer j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the coefficient register to zero on reset
        for (j = 0; j < KERNEL_SIZE; j++) begin
            coefficient_register[j] <= 'd0;
        end
    end else begin
        // Load the coefficients from the coefficient register
        for (j = 0; j < KERNEL_SIZE; j++) begin
            coefficients[j] <= coefficient_register[j];
        end
    end
end

// Step 5: Implement the edge handling
reg [DATA_W-1:0] edge_handling;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the edge handling to zero on reset
        edge_handling <= 'd0;
    end else begin
        // Perform the edge handling
        if (tap_chain[0] == 'd0) begin
            edge_handling <= 'd0; // Zero-padding
        end else begin
            edge_handling <= tap_chain[0];
        end
    end
end

// Step 6: Implement the power gating and enable signal
reg enable;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the enable signal to zero on reset
        enable <= 'd0;
    end else begin
        // Set the enable signal
        enable <= valid_in;
    end
end

// Step 7: Implement the output logic
reg [DATA_W+GAIN_W-1:0] output_register;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the output register to zero on reset
        output_register <= 'd0;
    end else if (enable) begin
        // Set the output register
        output_register <= accumulation[DATA_W+GAIN_W-1:0];
    end
end

assign valid_out = enable;
assign data_out = output_register;

// Step 8: Implement the pipeline fill and latency
reg [DATA_W-1:0] pipeline_register [KERNEL_SIZE-1:0];
integer k;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the pipeline register to zero on reset
        for (k = 0; k < KERNEL_SIZE; k++) begin
            pipeline_register[k] <= 'd0;
        end
    end else if (enable) begin
        // Shift the pipeline register
        for (k = KERNEL_SIZE-1; k > 0; k--) begin
            pipeline_register[k] <= pipeline_register[k-1];
        end
        pipeline_register[0] <= tap_chain[0];
    end
end

endmodule