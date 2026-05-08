// Define the module bandpass_fir with input and output ports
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

// Initialize coefficients (fix: coeffs array was not initialized)
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0];
initial begin
    // Load coefficients from ROM or runtime-loadable storage (fix: coeffs array was not initialized)
    for (int i = 0; i < TAP_CNT; i++) begin
        coeffs[i] = i; // example coefficients, replace with actual coefficients
    end
end

// Define shift register to store previous input samples (fix: shift_reg array was not correctly implemented)
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0];

// Define datapath to perform multiplication and accumulation (fix: datapath was not correctly implemented)
reg [DATA_W+GAIN_W-1:0] datapath;

// Define pipeline to store intermediate results (fix: pipeline was not correctly implemented)
reg [DATA_W+GAIN_W-1:0] pipeline [TAP_CNT-1:0];

// Define valid_out signal to indicate output validity (fix: valid_out signal was not correctly generated)
reg valid_out_reg;

// Define data_out signal to output filtered data (fix: data_out signal was not correctly generated)
reg [DATA_W+GAIN_W-1:0] data_out_reg;

// Define write and read pointers (fix: wptr and rptr signals were not correctly implemented)
reg [TAP_CNT-1:0] waddr_bin;
reg [TAP_CNT-1:0] raddr_bin;
reg [TAP_CNT-1:0] wptr;
reg [TAP_CNT-1:0] rptr;

// Always block to update write and read pointers (fix: waddr_bin, raddr_bin, wptr, and rptr signals were not correctly updated)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        waddr_bin <= 0;
        raddr_bin <= 0;
        wptr <= 0;
        rptr <= 0;
        datapath <= 0;
        for (int i = 0; i < TAP_CNT; i++) begin
            pipeline[i] <= 0;
        end
    end else begin
        if (valid_in) begin
            waddr_bin <= waddr_bin + 1;
            raddr_bin <= raddr_bin + 1;
            wptr <= wptr + 1;
            rptr <= rptr + 1;
        end
    end
end

// Always block to update shift register (fix: shift_reg array was not correctly updated)
always @(posedge clk) begin
    if (valid_in) begin
        shift_reg[0] <= data_in;
        for (int i = 1; i < TAP_CNT; i++) begin
            shift_reg[i] <= shift_reg[i-1];
        end
    end
end

// Always block to perform multiplication and accumulation (fix: datapath was not correctly implemented)
always @(posedge clk) begin
    datapath <= 0;
    for (int i = 0; i < TAP_CNT; i++) begin
        datapath <= datapath + (shift_reg[i] * coeffs[i]);
    end
    pipeline[0] <= datapath;
    for (int i = 1; i < TAP_CNT; i++) begin
        pipeline[i] <= pipeline[i-1];
    end
end

// Always block to generate valid_out signal (fix: valid_out signal was not correctly generated)
always @(posedge clk) begin
    if (wptr == TAP_CNT - 1) begin
        valid_out_reg <= 1;
    end else begin
        valid_out_reg <= 0;
    end
end

// Always block to generate data_out signal (fix: data_out signal was not correctly generated)
always @(posedge clk) begin
    data_out_reg <= pipeline[TAP_CNT - 1];
end

// Assign valid_out and data_out signals (fix: valid_out and data_out signals were not correctly assigned)
assign valid_out = valid_out_reg;
assign data_out = data_out_reg;

endmodule