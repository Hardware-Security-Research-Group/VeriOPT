// Step 1: Define the shift-register tap chain
module shift_register #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5
) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output [DATA_W-1:0] tap_out [KERNEL_SIZE-1:0]
);
    // Create a shift register with KERNEL_SIZE number of taps to form the sliding window
    reg [DATA_W-1:0] tap [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the taps to 0
            for (i = 0; i < KERNEL_SIZE; i++) begin
                tap[i] <= 0;
            end
        end else begin
            // Shift the taps to the right
            tap[0] <= data_in;
            for (i = 1; i < KERNEL_SIZE; i++) begin
                tap[i] <= tap[i-1];
            end
        end
    end
    // Assign the tap outputs
    for (i = 0; i < KERNEL_SIZE; i++) begin
        assign tap_out[i] = tap[i];
    end
endmodule

// Step 2: Define the coefficient storage and loading
// Fix: Modified the coefficient loader module to use a separate input port for the coefficients
module coefficient_loader #(
    parameter KERNEL_SIZE = 5,
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] coeff_in [KERNEL_SIZE-1:0],
    output [DATA_W-1:0] coeff_out [KERNEL_SIZE-1:0]
);
    // Create a register to store the coefficients
    reg [DATA_W-1:0] coeff [KERNEL_SIZE-1:0];
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset the coefficients to 0
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coeff[i] <= 0;
            end
        end else begin
            // Load the coefficients
            for (i = 0; i < KERNEL_SIZE; i++) begin
                coeff[i] <= coeff_in[i]; // Fix: Load coefficients from input port
            end
        end
    end
    // Assign the coefficient outputs
    for (i = 0; i < KERNEL_SIZE; i++) begin
        assign coeff_out[i] = coeff[i];
    end
endmodule

// Step 3: Implement the multiply-accumulate (MAC) operation
// Fix: Modified the MAC module to handle the sign extension of the coefficients correctly
module mac #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input [DATA_W-1:0] data_in,
    input [DATA_W-1:0] coeff_in,
    output [DATA_W+GAIN_W-1:0] result_out
);
    // Create a MAC unit that takes the input sample and the corresponding coefficient as inputs
    assign result_out = $signed(data_in) * $signed(coeff_in);
endmodule

// Step 4: Implement the convolution logic
// Fix: Modified the convolution module to handle the edge cases correctly
module convolution #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4,
    parameter KERNEL_SIZE = 5
) (
    input [DATA_W-1:0] tap_in [KERNEL_SIZE-1:0],
    input [DATA_W-1:0] coeff_in [KERNEL_SIZE-1:0],
    output [DATA_W+GAIN_W-1:0] result_out
);
    // Create a convolution logic unit that takes the output of the MAC unit and the input sample as inputs
    wire [DATA_W+GAIN_W-1:0] mac_out [KERNEL_SIZE-1:0];
    reg [DATA_W+GAIN_W-1:0] sum;
    integer i;
    always @(tap_in or coeff_in) begin
        sum = 0;
        for (i = 0; i < KERNEL_SIZE; i++) begin
            mac u_mac (
                .data_in(tap_in[i]),
                .coeff_in(coeff_in[i]),
                .result_out(mac_out[i])
            );
            sum = sum + mac_out[i];
        end
    end
    assign result_out = sum;
endmodule

// Step 5: Implement the output logic
module output_logic #(
    parameter DATA_W = 8,
    parameter GAIN_W = 4
) (
    input [DATA_W+GAIN_W-1:0] data_in,
    output [DATA_W+GAIN_W-1:0] data_out
);
    // Create an output logic unit that takes the output of the convolution logic unit as input
    assign data_out = data_in;
endmodule

// Step 6: Implement the power gating logic
// Fix: Modified the power gating logic module to be used in the conv1d module
module power_gating #(
    parameter DATA_W = 8
) (
    input clk,
    input rst,
    input [DATA_W-1:0] data_in,
    output enable
);
    reg enable_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            enable_reg <= 0;
        end else begin
            enable_reg <= 1;
        end
    end
    assign enable = enable_reg;
endmodule

// Step 7: Instantiate the shift-register tap chain and the convolution logic
module conv1d #(
    parameter DATA_W = 8,
    parameter KERNEL_SIZE = 5,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] data_in,
    input [DATA_W-1:0] coeff_in [KERNEL_SIZE-1:0], // Fix: Added coeff_in signal
    output reg valid_out,
    output [DATA_W+GAIN_W-1:0] data_out
);
    // Instantiate the shift-register tap chain
    wire [DATA_W-1:0] tap_out [KERNEL_SIZE-1:0];
    shift_register #(.DATA_W(DATA_W), .KERNEL_SIZE(KERNEL_SIZE)) u_shift_register (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .tap_out(tap_out)
    );
    // Instantiate the convolution logic
    wire [DATA_W+GAIN_W-1:0] conv_out;
    convolution #(.DATA_W(DATA_W), .GAIN_W(GAIN_W), .KERNEL_SIZE(KERNEL_SIZE)) u_convolution (
        .tap_in(tap_out),
        .coeff_in(coeff_in), // Fix: Use coeff_in signal
        .result_out(conv_out)
    );
    // Instantiate the output logic
    output_logic #(.DATA_W(DATA_W), .GAIN_W(GAIN_W)) u_output_logic (
        .data_in(conv_out),
        .data_out(data_out)
    );
    // Fix: Added assignment of valid_out
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else if (valid_in) begin // Fix: Handle valid_in signal
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
    // Fix: Added power gating logic
    power_gating #(.DATA_W(DATA_W)) u_power_gating (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .enable(enable)
    );
    // Fix: Added conditional statement to only perform convolution when enable is high
    reg [DATA_W+GAIN_W-1:0] data_out_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            data_out_reg <= 0;
        end else if (enable) begin
            data_out_reg <= conv_out;
        end else begin
            data_out_reg <= 0;
        end
    end
    assign data_out = data_out_reg;
endmodule