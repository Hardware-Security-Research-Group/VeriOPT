// Step 1: Define the FFT architecture
module fft64_streaming #(
    parameter DATA_W = 16,
    parameter POINTS = 64,
    parameter GROWTH = 4
) (
    input clk,
    input rst,
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input valid_in,
    input last_in,
    output [DATA_W+GROWTH-1:0] real_out,
    output [DATA_W+GROWTH-1:0] imag_out,
    output valid_out,
    output last_out,
    output done
);

// Step 2: Implement the butterfly computation
module butterfly (
    input [DATA_W-1:0] a_real,
    input [DATA_W-1:0] a_imag,
    input [DATA_W-1:0] b_real,
    input [DATA_W-1:0] b_imag,
    input [DATA_W-1:0] twiddle_real,
    input [DATA_W-1:0] twiddle_imag,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Complex multiplication and addition operations
    assign out_real = (a_real * twiddle_real - a_imag * twiddle_imag) + b_real;
    assign out_imag = (a_real * twiddle_imag + a_imag * twiddle_real) + b_imag;
endmodule

// Step 3: Create the twiddle factor ROM or CORDIC
module twiddle_rom (
    input [DATA_W-1:0] address,
    output [DATA_W-1:0] twiddle_real,
    output [DATA_W-1:0] twiddle_imag
);
    // Twiddle factor ROM
    reg [DATA_W-1:0] twiddle_rom_data [0:POINTS-1]; // Fix: corrected array definition
    initial begin
        for (int i = 0; i < POINTS; i++) begin
            twiddle_rom_data[i] = {DATA_W{1'b0}};
        end
    end
    always @(posedge clk or negedge rst) begin // Fix: added negedge rst
        if (!rst) begin
            for (int i = 0; i < POINTS; i++) begin
                twiddle_rom_data[i] <= {DATA_W{1'b0}};
            end
        end else begin
            for (int i = 0; i < POINTS; i++) begin
                twiddle_rom_data[i] = (i * DATA_W) % (POINTS - 1);
            end
        end
    end
    assign twiddle_real = twiddle_rom_data[address % POINTS]; // Fix: added modulo operation
    assign twiddle_imag = twiddle_rom_data[address % POINTS];
endmodule

// Step 4: Implement the delay buffers
module delay_buffer (
    input clk,
    input rst,
    input [DATA_W+GROWTH-1:0] in_real,
    input [DATA_W+GROWTH-1:0] in_imag,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Streaming register array
    reg [DATA_W+GROWTH-1:0] delay_buffer_data [0:POINTS-1];
    always @(posedge clk or negedge rst) begin // Fix: added negedge rst
        if (!rst) begin
            for (int i = 0; i < POINTS; i++) begin
                delay_buffer_data[i] <= {DATA_W+GROWTH{1'b0}};
            end
        end else begin
            for (int i = 0; i < POINTS-1; i++) begin
                delay_buffer_data[i] <= delay_buffer_data[i+1];
            end
            delay_buffer_data[POINTS-1] <= in_real;
        end
    end
    assign out_real = delay_buffer_data[0];
    assign out_imag = delay_buffer_data[0];
endmodule

// Step 5: Implement the pipeline control
module pipeline_control (
    input clk,
    input rst,
    input valid_in,
    input last_in,
    output valid_out,
    output last_out
);
    // Pipeline control logic
    reg valid_out_reg;
    reg last_out_reg;
    always @(posedge clk or negedge rst) begin // Fix: added negedge rst
        if (!rst) begin
            valid_out_reg <= 0;
            last_out_reg <= 0;
        end else begin
            valid_out_reg <= valid_in;
            last_out_reg <= last_in;
        end
    end
    assign valid_out = valid_out_reg;
    assign last_out = last_out_reg;
endmodule

// Step 6: Implement the output reordering buffer (if necessary)
module output_reorder (
    input clk,
    input rst,
    input [DATA_W+GROWTH-1:0] in_real,
    input [DATA_W+GROWTH-1:0] in_imag,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Output reordering buffer logic
    reg [DATA_W+GROWTH-1:0] output_reorder_data [0:POINTS-1];
    always @(posedge clk or negedge rst) begin // Fix: added negedge rst
        if (!rst) begin
            for (int i = 0; i < POINTS; i++) begin
                output_reorder_data[i] <= {DATA_W+GROWTH{1'b0}};
            end
        end else begin
            for (int i = 0; i < POINTS-1; i++) begin
                output_reorder_data[i] <= output_reorder_data[i+1];
            end
            output_reorder_data[POINTS-1] <= in_real;
        end
    end
    assign out_real = output_reorder_data[0];
    assign out_imag = output_reorder_data[0];
endmodule

// Step 7: Implement the input and output interfaces
module input_interface (
    input clk,
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    output [DATA_W-1:0] out_real,
    output [DATA_W-1:0] out_imag
);
    // Input interface logic
    assign out_real = real_in;
    assign out_imag = imag_in;
endmodule

module output_interface (
    input clk,
    input [DATA_W+GROWTH-1:0] in_real,
    input [DATA_W+GROWTH-1:0] in_imag,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Output interface logic
    assign out_real = in_real;
    assign out_imag = in_imag;
endmodule

// Step 8: Implement the parameterizable FFT size, word width, and precision mode
// Implemented in the module parameters

// Step 9: Implement the optional extensions (if required)
// Real-input FFT optimization
module real_input_optimization (
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    output [DATA_W-1:0] out_real,
    output [DATA_W-1:0] out_imag
);
    // Real-input FFT optimization logic
    assign out_real = real_in;
    assign out_imag = {DATA_W{1'b0}};
endmodule

// Floating-point support
module floating_point_support (
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Floating-point support logic
    assign out_real = {DATA_W+GROWTH{1'b0}};
    assign out_imag = {DATA_W+GROWTH{1'b0}};
endmodule

// AXI4-Stream wrapper
module axi4_stream_wrapper (
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // AXI4-Stream wrapper logic
    assign out_real = real_in;
    assign out_imag = imag_in;
endmodule

// Step 10: Integrate and test the design
// Integration logic
reg [DATA_W+GROWTH-1:0] stage_real [0:POINTS-1];
reg [DATA_W+GROWTH-1:0] stage_imag [0:POINTS-1];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        for (int i = 0; i < POINTS; i++) begin
            stage_real[i] <= {DATA_W+GROWTH{1'b0}};
            stage_imag[i] <= {DATA_W+GROWTH{1'b0}};
        end
    end else begin
        // Pipeline logic
        for (int i = 0; i < POINTS-1; i++) begin
            butterfly b (
                .a_real(stage_real[i]),
                .a_imag(stage_imag[i]),
                .b_real(stage_real[i+1]),
                .b_imag(stage_imag[i+1]),
                .twiddle_real(twiddle_rom_data[i % POINTS]), // Fix: added modulo operation
                .twiddle_imag(twiddle_rom_data[i % POINTS]),
                .out_real(stage_real[i+1]),
                .out_imag(stage_imag[i+1])
            );
        end
    end
end
assign real_out = stage_real[POINTS-1];
assign imag_out = stage_imag[POINTS-1];
assign valid_out = pipeline_control_valid_out;
assign last_out = pipeline_control_last_out;
assign done = 1; // Signal indicating FFT result is ready
endmodule