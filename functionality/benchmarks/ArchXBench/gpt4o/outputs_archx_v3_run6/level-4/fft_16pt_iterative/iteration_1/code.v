// Helper module: Butterfly unit for Radix-2 FFT
module butterfly_unit #(
    parameter DATA_W = 12,
    parameter COEFF_W = 16
) (
    input signed [DATA_W-1:0] a_real,
    input signed [DATA_W-1:0] a_imag,
    input signed [DATA_W-1:0] b_real,
    input signed [DATA_W-1:0] b_imag,
    input signed [COEFF_W-1:0] twiddle_real,
    input signed [COEFF_W-1:0] twiddle_imag,
    output signed [DATA_W-1:0] out1_real,
    output signed [DATA_W-1:0] out1_imag,
    output signed [DATA_W-1:0] out2_real,
    output signed [DATA_W-1:0] out2_imag
);
    // Compute butterfly operation
    wire signed [DATA_W+COEFF_W-1:0] b_tw_real, b_tw_imag;
    assign b_tw_real = b_real * twiddle_real - b_imag * twiddle_imag;
    assign b_tw_imag = b_real * twiddle_imag + b_imag * twiddle_real;

    assign out1_real = a_real + b_tw_real[DATA_W+COEFF_W-2:COEFF_W];
    assign out1_imag = a_imag + b_tw_imag[DATA_W+COEFF_W-2:COEFF_W];
    assign out2_real = a_real - b_tw_real[DATA_W+COEFF_W-2:COEFF_W];
    assign out2_imag = a_imag - b_tw_imag[DATA_W+COEFF_W-2:COEFF_W];
endmodule

// Main module: 16-point Iterative Fixed-Point Radix-2 FFT/IFFT
module fft16_iterative #(
    parameter N = 16,
    parameter DATA_W = 12,
    parameter COEFF_W = 16,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input start,
    input mode, // 0: FFT, 1: IFFT
    input signed [DATA_W-1:0] data_real_in [0:N-1],
    input signed [DATA_W-1:0] data_imag_in [0:N-1],
    output reg signed [DATA_W+GAIN_W-1:0] data_real_out [0:N-1],
    output reg signed [DATA_W+GAIN_W-1:0] data_imag_out [0:N-1],
    output reg done
);

    // Internal Registers and Wires
    reg [3:0] state, next_state; // FSM states
    reg [3:0] stage;             // Current stage of FFT
    reg [3:0] butterfly_index;   // Current butterfly operation
    reg signed [DATA_W-1:0] data_real [0:N-1];
    reg signed [DATA_W-1:0] data_imag [0:N-1];

    // Twiddle Factor ROM
    reg signed [COEFF_W-1:0] twiddle_real [0:N/2-1];
    reg signed [COEFF_W-1:0] twiddle_imag [0:N/2-1];

    // Temporary storage for butterfly outputs
    reg signed [DATA_W-1:0] temp_out1_real, temp_out1_imag;
    reg signed [DATA_W-1:0] temp_out2_real, temp_out2_imag;

    // State Definitions
    localparam IDLE = 0, LOAD = 1, COMPUTE = 2, OUTPUT = 3, DONE = 4;

    // State Machine for Control Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    always @(*) begin
        case (state)
            IDLE:    next_state = start ? LOAD : IDLE;
            LOAD:    next_state = COMPUTE;
            COMPUTE: if (stage == 4) next_state = OUTPUT; else next_state = COMPUTE;
            OUTPUT:  next_state = DONE;
            DONE:    next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

    // Input Data Handling
    always @(posedge clk) begin
        if (state == LOAD) begin
            data_real <= data_real_in;
            data_imag <= data_imag_in;
            stage <= 0;
            butterfly_index <= 0;
        end
    end

    // Butterfly Computation
    always @(posedge clk) begin
        if (state == COMPUTE) begin
            // Compute butterfly operations
            // Use butterfly_index to track pairs
            // Apply butterfly logic here
            butterfly_unit #(.DATA_W(DATA_W), .COEFF_W(COEFF_W)) bf_unit (
                .a_real(data_real[butterfly_index]),
                .a_imag(data_imag[butterfly_index]),
                .b_real(data_real[butterfly_index + 1]),
                .b_imag(data_imag[butterfly_index + 1]),
                .twiddle_real(twiddle_real[butterfly_index]),
                .twiddle_imag(twiddle_imag[butterfly_index]),
                .out1_real(temp_out1_real),
                .out1_imag(temp_out1_imag),
                .out2_real(temp_out2_real),
                .out2_imag(temp_out2_imag)
            );

            // Update data arrays with butterfly results
            data_real[butterfly_index] <= temp_out1_real;
            data_imag[butterfly_index] <= temp_out1_imag;
            data_real[butterfly_index + 1] <= temp_out2_real;
            data_imag[butterfly_index + 1] <= temp_out2_imag;

            // Manage butterfly index and stage
            if (butterfly_index == N-2) begin
                butterfly_index <= 0;
                stage <= stage + 1;
            end else begin
                butterfly_index <= butterfly_index + 2;
            end
        end
    end

    // Twiddle Factor Management
    initial begin
        // Initialize twiddle factor ROM with placeholder values
        // Replace these with correct values as needed
        twiddle_real[0] = 16'h4000; // Example: cos(0)
        twiddle_imag[0] = 16'h0000; // Example: sin(0)
        // Further initialization needed for full functionality
    end

    // Scaling and Output
    always @(posedge clk) begin
        if (state == OUTPUT) begin
            // Fix: Loop to assign scaled outputs
            integer i;
            for (i = 0; i < N; i = i + 1) begin
                data_real_out[i] <= data_real[i] <<< GAIN_W;
                data_imag_out[i] <= data_imag[i] <<< GAIN_W;
            end
        end
    end

    // Completion Signal
    always @(posedge clk) begin
        if (state == DONE) begin
            done <= 1; // Fix: Correctly set done signal high
        end else begin
            done <= 0;
        end
    end

    // Initial reset
    initial begin
        done = 0;
        state = IDLE;
    end
endmodule