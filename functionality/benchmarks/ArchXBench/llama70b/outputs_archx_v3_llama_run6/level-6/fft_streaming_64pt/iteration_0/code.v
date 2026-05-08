// Define a module for the butterfly unit
module butterfly_unit #(
    parameter DATA_W = 16,
    parameter GROWTH = 4
) (
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input [DATA_W-1:0] real_twiddle,
    input [DATA_W-1:0] imag_twiddle,
    output [DATA_W+GROWTH-1:0] real_out,
    output [DATA_W+GROWTH-1:0] imag_out
);
    // Implementation step 2: Implement the radix-2 butterfly unit
    reg [DATA_W+GROWTH-1:0] temp_real;
    reg [DATA_W+GROWTH-1:0] temp_imag;
    always @(*) begin
        // Perform complex multiplication
        temp_real = real_in * real_twiddle - imag_in * imag_twiddle;
        temp_imag = real_in * imag_twiddle + imag_in * real_twiddle;
        // Assign output
        real_out = temp_real;
        imag_out = temp_imag;
    end
endmodule

// Define a module for the twiddle factor ROM
module twiddle_factor_rom #(
    parameter DATA_W = 16,
    parameter POINTS = 64
) (
    input [5:0] addr,
    output [DATA_W-1:0] real_twiddle,
    output [DATA_W-1:0] imag_twiddle
);
    // Implementation step 3: Implement the twiddle factor ROM
    reg [DATA_W-1:0] rom_real[POINTS-1:0];
    reg [DATA_W-1:0] rom_imag[POINTS-1:0];
    integer i;
    initial begin
        for (i = 0; i < POINTS; i++) begin
            // Initialize the twiddle factor ROM
            rom_real[i] = 16'd1; // Cosine component
            rom_imag[i] = 16'd0; // Sine component
        end
    end
    always @(*) begin
        // Assign output
        real_twiddle = rom_real[addr];
        imag_twiddle = rom_imag[addr];
    end
endmodule

// Define a module for the delay buffer
module delay_buffer #(
    parameter DATA_W = 16,
    parameter DEPTH = 64
) (
    input [DATA_W-1:0] real_in,
    input [DATA_W-1:0] imag_in,
    input clk,
    output [DATA_W-1:0] real_out,
    output [DATA_W-1:0] imag_out
);
    // Implementation step 4: Implement the delay buffer
    reg [DATA_W-1:0] buffer_real[DEPTH-1:0];
    reg [DATA_W-1:0] buffer_imag[DEPTH-1:0];
    integer i;
    always @(posedge clk) begin
        for (i = DEPTH-1; i > 0; i--) begin
            // Shift the buffer
            buffer_real[i] = buffer_real[i-1];
            buffer_imag[i] = buffer_imag[i-1];
        end
        // Assign input to the buffer
        buffer_real[0] = real_in;
        buffer_imag[0] = imag_in;
    end
    always @(*) begin
        // Assign output
        real_out = buffer_real[DEPTH-1];
        imag_out = buffer_imag[DEPTH-1];
    end
endmodule

// Define the top-level module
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
    // Implementation step 1: Define the FFT architecture
    parameter STAGES = $clog2(POINTS);
    // Implementation step 5: Design the pipeline control
    reg [STAGES-1:0] stage;
    reg valid;
    reg last;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage <= 0;
            valid <= 0;
            last <= 0;
        end else if (valid_in) begin
            // Propagate the valid signal
            valid <= 1;
            // Propagate the last signal
            last <= last_in;
            // Increment the stage
            stage <= stage + 1;
        end else begin
            valid <= 0;
            last <= 0;
        end
    end
    // Implementation step 6: Implement the input and output interfaces
    reg [DATA_W+GROWTH-1:0] real_temp;
    reg [DATA_W+GROWTH-1:0] imag_temp;
    always @(*) begin
        // Assign output
        real_out = real_temp;
        imag_out = imag_temp;
        valid_out = valid;
        last_out = last;
        done = (stage == STAGES);
    end
    // Implementation step 7: Add support for real-input FFT optimization (optional)
    // Not implemented in this example
    // Implementation step 8: Add support for floating-point arithmetic (optional)
    // Not implemented in this example
    // Implementation step 9: Implement the AXI4-stream wrapper (optional)
    // Not implemented in this example
    // Implementation step 10: Verify the design
    // Not implemented in this example
    // Instantiate the butterfly unit
    butterfly_unit u_butterfly_unit (
       .real_in(real_in),
       .imag_in(imag_in),
       .real_twiddle(),
       .imag_twiddle(),
       .real_out(real_temp),
       .imag_out(imag_temp)
    );
    // Instantiate the twiddle factor ROM
    twiddle_factor_rom u_twiddle_factor_rom (
       .addr(stage),
       .real_twiddle(),
       .imag_twiddle()
    );
    // Instantiate the delay buffer
    delay_buffer u_delay_buffer (
       .real_in(real_in),
       .imag_in(imag_in),
       .clk(clk),
       .real_out(),
       .imag_out()
    );
endmodule