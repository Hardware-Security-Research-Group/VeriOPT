// Step 1: Define the module and parameters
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

// Step 2: Implement the FIR filter coefficients
reg [DATA_W-1:0] COEFFS [0:TAP_CNT-1];

// Step 3: Design the FIR filter pipeline
reg [DATA_W-1:0] pipeline [0:TAP_CNT-1];

// Step 4: Implement the multiplier-accumulator (MAC)
module mac(
    input [DATA_W-1:0] a,
    input [DATA_W-1:0] b,
    output [DATA_W+GAIN_W-1:0] out
);
    assign out = a * b;
endmodule

// Step 5: Implement the pipeline registers
reg [DATA_W-1:0] pipeline_reg [0:TAP_CNT-1];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline_reg[i] <= 0;
        end
    end else if (valid_in) begin
        for (int i = TAP_CNT-1; i > 0; i--) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
        pipeline_reg[0] <= data_in;
    end
end

// Step 6: Implement the valid signal generation
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 0;
    end else if (valid_in && pipeline_reg[TAP_CNT-1] != 0) begin
        valid_out_reg <= 1;
    end else begin
        valid_out_reg <= 0;
    end
end
assign valid_out = valid_out_reg;

// Step 7: Implement the output data generation
reg [DATA_W+GAIN_W-1:0] data_out_reg;
wire [DATA_W+GAIN_W-1:0] pipeline_out;
assign pipeline_out = 0;
// Implement the FIR filter pipeline
for (genvar i = 0; i < TAP_CNT; i++) begin
    mac mac_i(
        .a(pipeline_reg[i]),
        .b(COEFFS[i]),
        .out()
    );
    if (i == 0) begin
        assign pipeline_out = mac_i.out;
    end else begin
        mac mac_i_out(
            .a(pipeline_out),
            .b(mac_i.out),
            .out(pipeline_out)
        );
    end
end
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out_reg <= 0;
    end else if (valid_in && pipeline_reg[TAP_CNT-1] != 0) begin
        data_out_reg <= pipeline_out;
    end else begin
        data_out_reg <= 0;
    end
end
assign data_out = data_out_reg;

// Step 8: Implement the edge handling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 0;
        end
    end else if (!valid_in) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 0;
        end
    end
end

// Step 9: Implement the coefficient loading
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= 0;
        end
    end else begin
        // Load coefficients here, this is just an example
        for (int i = 0; i < TAP_CNT; i++) begin
            COEFFS[i] <= i;
        end
    end
end

// Step 10: Test and verify the design
// This step is not implemented here, as it requires a testbench

endmodule