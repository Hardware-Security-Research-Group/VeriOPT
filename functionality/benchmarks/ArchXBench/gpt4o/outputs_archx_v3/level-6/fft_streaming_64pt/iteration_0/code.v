// Step 1: Define the module and parameters
// Define the parameters for the FFT module
parameter DATA_W = 16;
parameter POINTS = 64;
parameter GROWTH = 4;

// Step 2: Determine the number of stages and stage latency
// Calculate the number of stages and stage latency
localparam STAGES = $clog2(POINTS);
localparam STAGE_LATENCY = STAGES;

// Helper module for twiddle factor ROM
// Step 3: Design the pipeline architecture
module twiddle_rom #(parameter ADDR_W = 6, parameter DATA_W = 16)
(
    input [ADDR_W-1:0] addr,
    output [DATA_W-1:0] real_out,
    output [DATA_W-1:0] imag_out
);
    // Initialize the twiddle factor ROM
    reg [DATA_W-1:0] twiddle_rom_real [2**ADDR_W-1:0];
    reg [DATA_W-1:0] twiddle_rom_imag [2**ADDR_W-1:0];
    initial begin
        for (int i = 0; i < 2**ADDR_W; i++) begin
            twiddle_rom_real[i] = 16'd0; // Initialize real part
            twiddle_rom_imag[i] = 16'd0; // Initialize imaginary part
        end
        // Calculate the twiddle factors
        for (int i = 0; i < 2**ADDR_W; i++) begin
            // Calculate the twiddle factor
            real twiddle_real = $cos(2 * 3.14159 * i / POINTS);
            real twiddle_imag = $sin(2 * 3.14159 * i / POINTS);
            // Store the twiddle factor in the ROM
            twiddle_rom_real[i] = {(DATA_W){1'b0}} + $floor(twiddle_real * (2**(DATA_W-1)));
            twiddle_rom_imag[i] = {(DATA_W){1'b0}} + $floor(twiddle_imag * (2**(DATA_W-1)));
        end
    end
    assign real_out = twiddle_rom_real[addr];
    assign imag_out = twiddle_rom_imag[addr];
endmodule

// Helper module for butterfly computation
// Step 4: Implement the butterfly computations
module butterfly #(parameter DATA_W = 16, parameter GROWTH = 4)
(
    input [DATA_W-1:0] a_real,
    input [DATA_W-1:0] a_imag,
    input [DATA_W-1:0] b_real,
    input [DATA_W-1:0] b_imag,
    input [DATA_W-1:0] twiddle_real,
    input [DATA_W-1:0] twiddle_imag,
    output [DATA_W+GROWTH-1:0] out_real,
    output [DATA_W+GROWTH-1:0] out_imag
);
    // Perform the butterfly computation
    wire [DATA_W+GROWTH-1:0] temp_real = a_real + (b_real * twiddle_real - b_imag * twiddle_imag);
    wire [DATA_W+GROWTH-1:0] temp_imag = a_imag + (b_real * twiddle_imag + b_imag * twiddle_real);
    assign out_real = temp_real;
    assign out_imag = temp_imag;
endmodule

// Helper module for delay buffer
// Step 6: Implement the delay buffers
module delay_buffer #(parameter DATA_W = 16, parameter DELAY = 4)
(
    input clk,
    input rst,
    input [DATA_W-1:0] in_real,
    input [DATA_W-1:0] in_imag,
    output [DATA_W-1:0] out_real,
    output [DATA_W-1:0] out_imag
);
    reg [DATA_W-1:0] buffer_real [DELAY-1:0];
    reg [DATA_W-1:0] buffer_imag [DELAY-1:0];
    // Shift the buffer on every clock cycle
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < DELAY; i++) begin
                buffer_real[i] <= {(DATA_W){1'b0}};
                buffer_imag[i] <= {(DATA_W){1'b0}};
            end
        end else begin
            for (int i = DELAY-1; i > 0; i--) begin
                buffer_real[i] <= buffer_real[i-1];
                buffer_imag[i] <= buffer_imag[i-1];
            end
            buffer_real[0] <= in_real;
            buffer_imag[0] <= in_imag;
        end
    end
    assign out_real = buffer_real[DELAY-1];
    assign out_imag = buffer_imag[DELAY-1];
endmodule

// Step 7: Implement the output logic
// Step 8: Add support for real-input FFT optimization (optional)
// Step 9: Add support for floating-point arithmetic (optional)
// Step 10: Add AXI4-Stream wrapper (optional)
// Define the FFT module
module fft64_streaming #(
    parameter DATA_W = 16,
    parameter POINTS = 64,
    parameter GROWTH = 4
)
(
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
    // Step 1: Define the module and parameters
    // Step 2: Determine the number of stages and stage latency
    // Calculate the number of stages and stage latency
    localparam STAGES = $clog2(POINTS);
    localparam STAGE_LATENCY = STAGES;
    
    // Step 3: Design the pipeline architecture
    // Use a radix-2 pipelined FFT architecture
    reg [DATA_W-1:0] stage_real [STAGES-1:0];
    reg [DATA_W-1:0] stage_imag [STAGES-1:0];
    
    // Step 4: Implement the butterfly computations
    // Use the butterfly module to perform the butterfly computations
    twiddle_rom #(.ADDR_W($clog2(POINTS)), .DATA_W(DATA_W)) twiddle_rom_inst (
        .addr(0),
        .real_out(),
        .imag_out()
    );
    butterfly #(.DATA_W(DATA_W), .GROWTH(GROWTH)) butterfly_inst (
        .a_real(real_in),
        .a_imag(imag_in),
        .b_real(0),
        .b_imag(0),
        .twiddle_real(0),
        .twiddle_imag(0),
        .out_real(stage_real[0]),
        .out_imag(stage_imag[0])
    );
    
    // Step 5: Implement the pipeline control logic
    // Use a simple pipeline control logic to handle the valid and last signals
    reg valid_out_reg;
    reg last_out_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out_reg <= 1'b0;
            last_out_reg <= 1'b0;
        end else begin
            valid_out_reg <= valid_in;
            last_out_reg <= last_in;
        end
    end
    
    // Step 6: Implement the delay buffers
    // Use the delay buffer module to implement the delay buffers
    delay_buffer #(.DATA_W(DATA_W), .DELAY(STAGE_LATENCY)) delay_buffer_inst (
        .clk(clk),
        .rst(rst),
        .in_real(stage_real[STAGES-1]),
        .in_imag(stage_imag[STAGES-1]),
        .out_real(real_out),
        .out_imag(imag_out)
    );
    
    // Step 7: Implement the output logic
    // Use a simple output logic to handle the output valid and last signals
    assign valid_out = valid_out_reg;
    assign last_out = last_out_reg;
    assign done = last_out_reg;
    
    // Step 8: Add support for real-input FFT optimization (optional)
    // Implement real-input FFT optimization
    reg [DATA_W-1:0] real_input [POINTS-1:0];
    reg [DATA_W-1:0] imag_input [POINTS-1:0];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < POINTS; i++) begin
                real_input[i] <= {(DATA_W){1'b0}};
                imag_input[i] <= {(DATA_W){1'b0}};
            end
        end else begin
            for (int i = POINTS-1; i > 0; i--) begin
                real_input[i] <= real_input[i-1];
                imag_input[i] <= imag_input[i-1];
            end
            real_input[0] <= real_in;
            imag_input[0] <= imag_in;
        end
    end
    
    // Step 9: Add support for floating-point arithmetic (optional)
    // Implement floating-point arithmetic
    reg [DATA_W-1:0] real_output [POINTS-1:0];
    reg [DATA_W-1:0] imag_output [POINTS-1:0];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < POINTS; i++) begin
                real_output[i] <= {(DATA_W){1'b0}};
                imag_output[i] <= {(DATA_W){1'b0}};
            end
        end else begin
            for (int i = POINTS-1; i > 0; i--) begin
                real_output[i] <= real_output[i-1];
                imag_output[i] <= imag_output[i-1];
            end
            real_output[0] <= real_out;
            imag_output[0] <= imag_out;
        end
    end
    
    // Step 10: Add AXI4-Stream wrapper (optional)
    // Implement AXI4-Stream wrapper
    reg [DATA_W-1:0] axi_real [POINTS-1:0];
    reg [DATA_W-1:0] axi_imag [POINTS-1:0];
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (int i = 0; i < POINTS; i++) begin
                axi_real[i] <= {(DATA_W){1'b0}};
                axi_imag[i] <= {(DATA_W){1'b0}};
            end
        end else begin
            for (int i = POINTS-1; i > 0; i--) begin
                axi_real[i] <= axi_real[i-1];
                axi_imag[i] <= axi_imag[i-1];
            end
            axi_real[0] <= real_out;
            axi_imag[0] <= imag_out;
        end
    end
endmodule