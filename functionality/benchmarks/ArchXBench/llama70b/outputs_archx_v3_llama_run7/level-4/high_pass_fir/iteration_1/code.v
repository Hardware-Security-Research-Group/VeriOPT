// Define the coefficients module
module coefficients #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    output reg [DATA_W+GAIN_W-1:0] coeffs [TAP_CNT-1:0]
);
// Step 4: Implement the Spectral Inversion
// Generate the coefficients using spectral inversion
integer i;
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        // Fix: coefficients should be generated using spectral inversion
        if (i == (TAP_CNT-1)/2) begin
            coeffs[i] <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            coeffs[i] <= (1 << (DATA_W+GAIN_W-1)) / (TAP_CNT-1);
        end
    end
end
endmodule

// Define the DC-blocking mode module
module dc_blocking #(
    parameter DATA_W  = 16
) (
    input                       clk,
    input                       rst,
    input [DATA_W-1:0]          data_in,
    output [DATA_W-1:0]         data_out
);
// Step 5: Implement the DC-Blocking Mode (Optional)
// Implement the DC-blocking mode
reg [DATA_W-1:0] prev_data;
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        prev_data <= 'd0;
    end else begin
        prev_data <= data_in;
    end
end
assign data_out = data_in - prev_data;
endmodule

// Define the dynamic reconfiguration module
module dynamic_reconfiguration #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31
) (
    input                       clk,
    input [DATA_W-1:0]          data_in,
    output [DATA_W-1:0]         data_out
);
// Step 6: Implement the Dynamic Reconfiguration (Optional)
// Implement the dynamic reconfiguration
reg [DATA_W-1:0] coeffs [TAP_CNT-1:0];
integer i;
always @(posedge clk) begin
    for (i = 0; i < TAP_CNT; i++) begin
        // Fix: coefficients should be generated using dynamic reconfiguration
        if (i == (TAP_CNT-1)/2) begin
            coeffs[i] <= -(1 << (DATA_W-1));
        end else begin
            coeffs[i] <= (1 << (DATA_W-1)) / (TAP_CNT-1);
        end
    end
end
assign data_out = data_in;
endmodule

// Define the test-pulse injection port module
module test_pulse_injection #(
    parameter DATA_W  = 16
) (
    input                       clk,
    input                       rst,
    input [DATA_W-1:0]          data_in,
    output [DATA_W-1:0]         data_out
);
// Step 7: Implement the Test-Pulse Injection Port (Optional)
// Implement the test-pulse injection port
reg [DATA_W-1:0] test_pulse;
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        test_pulse <= 'd0;
    end else begin
        test_pulse <= (1 << (DATA_W-1));
    end
end
assign data_out = data_in + test_pulse;
endmodule

// Define the high-pass FIR filter module
module highpass_fir #(
    parameter DATA_W  = 16,
    parameter TAP_CNT = 31,
    parameter GAIN_W  = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input      [DATA_W-1:0]     data_in,
    output                      valid_out,
    output reg [DATA_W+GAIN_W-1:0] data_out
);
// Step 1: Define the Module and Parameters
// Define the module and parameters
wire [DATA_W+GAIN_W-1:0] coeffs [TAP_CNT-1:0];
coefficients #(.DATA_W(DATA_W), .TAP_CNT(TAP_CNT), .GAIN_W(GAIN_W)) coefficients_module (.clk(clk), .coeffs(coeffs));

// Step 2: Implement the Shift Register
// Implement the shift register
reg [DATA_W-1:0] shift_reg [TAP_CNT-1:0];
integer i;
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        for (i = 0; i < TAP_CNT; i++) begin
            shift_reg[i] <= 'd0;
        end
    end else if (valid_in) begin
        shift_reg[0] <= data_in;
        for (i = 1; i < TAP_CNT; i++) begin
            shift_reg[i] <= shift_reg[i-1];
        end
    end
end

// Step 3: Implement the MAC (Multiply-Accumulate) Unit
// Implement the MAC unit
reg [DATA_W+GAIN_W-1:0] mac_out;
reg [DATA_W+GAIN_W-1:0] mac_temp [TAP_CNT-1:0];
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        mac_out <= 'd0;
        for (i = 0; i < TAP_CNT; i++) begin
            mac_temp[i] <= 'd0;
        end
    end else begin
        mac_out <= 'd0;
        for (i = 0; i < TAP_CNT; i++) begin
            // Fix: coefficients should be used from the coefficients module
            mac_temp[i] <= shift_reg[i] * coeffs[i];
            if (i == 0) begin
                mac_out <= mac_temp[i];
            end else begin
                mac_out <= mac_out + mac_temp[i];
            end
        end
    end
end

// Step 8: Implement the Output Logic
// Implement the output logic
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        valid_out_reg <= (shift_reg[TAP_CNT-1] != 'd0);
    end
end
assign valid_out = valid_out_reg;

// Step 9: Implement the Saturation and Rounding Logic
// Implement the saturation and rounding logic
always @(posedge clk or posedge rst) begin
    // Fix: added rst to the sensitivity list
    if (rst) begin
        data_out <= 'd0;
    end else if (valid_out_reg) begin
        if (mac_out >= (1 << (DATA_W+GAIN_W-1))) begin
            data_out <= (1 << (DATA_W+GAIN_W-1)) - 1;
        end else if (mac_out < -(1 << (DATA_W+GAIN_W-1))) begin
            data_out <= -(1 << (DATA_W+GAIN_W-1));
        end else begin
            data_out <= mac_out;
        end
    end
end

// Optional features
wire [DATA_W-1:0] dc_blocked_data;
dc_blocking #(.DATA_W(DATA_W)) dc_blocking_module (.clk(clk), .rst(rst), .data_in(data_in), .data_out(dc_blocked_data));

wire [DATA_W-1:0] dynamically_reconfigured_data;
dynamic_reconfiguration #(.DATA_W(DATA_W), .TAP_CNT(TAP_CNT)) dynamic_reconfiguration_module (.clk(clk), .data_in(data_in), .data_out(dynamically_reconfigured_data));

wire [DATA_W-1:0] test_pulsed_data;
test_pulse_injection #(.DATA_W(DATA_W)) test_pulse_injection_module (.clk(clk), .rst(rst), .data_in(data_in), .data_out(test_pulsed_data));

endmodule