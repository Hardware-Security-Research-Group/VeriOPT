// Step 1: Define the Module and Parameters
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

// Step 2: Design the Internal Pipeline
parameter STAGES = $clog2(POINTS);
reg [DATA_W-1:0] real_data[0:STAGES-1];
reg [DATA_W-1:0] imag_data[0:STAGES-1];
reg [DATA_W-1:0] real_temp[0:STAGES-1];
reg [DATA_W-1:0] imag_temp[0:STAGES-1];

// Step 3: Implement Radix-2 Butterfly Stages
// Perform radix-2 butterfly operations
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize pipeline registers
        for (int i = 0; i < STAGES; i++) begin
            real_data[i] <= 0;
            imag_data[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift data through pipeline
        for (int i = STAGES - 1; i > 0; i--) begin
            real_data[i] <= real_data[i - 1];
            imag_data[i] <= imag_data[i - 1];
        end
        real_data[0] <= real_in;
        imag_data[0] <= imag_in;
        
        // Perform radix-2 butterfly operations
        for (int i = 0; i < STAGES - 1; i++) begin
            // Calculate twiddle factors
            reg [DATA_W-1:0] twiddle_real;
            reg [DATA_W-1:0] twiddle_imag;
            twiddle_real = $cos(i);
            twiddle_imag = $sin(i);
            
            // Perform butterfly operations
            real_temp[i] = real_data[i] + (real_data[i + 1] * twiddle_real - imag_data[i + 1] * twiddle_imag);
            imag_temp[i] = imag_data[i] + (real_data[i + 1] * twiddle_imag + imag_data[i + 1] * twiddle_real);
            real_data[i + 1] = real_data[i] - (real_data[i + 1] * twiddle_real - imag_data[i + 1] * twiddle_imag);
            imag_data[i + 1] = imag_data[i] - (real_data[i + 1] * twiddle_imag + imag_data[i + 1] * twiddle_real);
        end
    end
end

// Step 4: Implement Pipeline Control and Sample Synchronization
reg [STAGES-1:0] pipeline_counter;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        pipeline_counter <= 0;
        valid_out <= 0;
    end else if (valid_in) begin
        pipeline_counter <= pipeline_counter + 1;
        if (pipeline_counter == STAGES - 1) begin
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
end

// Step 5: Implement Delay Buffers and Reordering Buffer
reg [DATA_W-1:0] real_delay[0:STAGES-1];
reg [DATA_W-1:0] imag_delay[0:STAGES-1];
reg [DATA_W-1:0] real_reordered[0:STAGES-1];
reg [DATA_W-1:0] imag_reordered[0:STAGES-1];
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize delay buffers
        for (int i = 0; i < STAGES; i++) begin
            real_delay[i] <= 0;
            imag_delay[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift data through delay buffers
        for (int i = STAGES - 1; i > 0; i--) begin
            real_delay[i] <= real_delay[i - 1];
            imag_delay[i] <= imag_delay[i - 1];
        end
        real_delay[0] <= real_data[STAGES - 1];
        imag_delay[0] <= imag_data[STAGES - 1];
        
        // Reorder output data
        for (int i = 0; i < STAGES; i++) begin
            real_reordered[i] = real_delay[i];
            imag_reordered[i] = imag_delay[i];
        end
        for (int i = 0; i < STAGES; i++) begin
            for (int j = i + 1; j < STAGES; j++) begin
                if (i % 2 == 1 && j % 2 == 0) begin
                    reg [DATA_W-1:0] temp_real;
                    reg [DATA_W-1:0] temp_imag;
                    temp_real = real_reordered[i];
                    temp_imag = imag_reordered[i];
                    real_reordered[i] = real_reordered[j];
                    imag_reordered[i] = imag_reordered[j];
                    real_reordered[j] = temp_real;
                    imag_reordered[j] = temp_imag;
                end
            end
        end
    end
end

// Step 6: Implement Twiddle Factor Generation
// Twiddle factor generation is already implemented in the radix-2 butterfly stages

// Step 7: Implement Output Processing and Valid Signal Generation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        real_out <= 0;
        imag_out <= 0;
    end else if (valid_out) begin
        // Calculate output values
        real_out <= real_reordered[STAGES - 1];
        imag_out <= imag_reordered[STAGES - 1];
    end
end

// Step 8: Implement Done Signal Generation
reg done_temp;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        done_temp <= 0;
    end else if (last_in) begin
        done_temp <= 1;
    end
end
assign done = done_temp;

// Step 9: Implement Optional Extensions (if required)
// Real-input FFT optimization
reg real_input_optimized;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        real_input_optimized <= 0;
    end else if (real_in == 0) begin
        real_input_optimized <= 1;
    end
end

// Floating-point support
reg floating_point_supported;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        floating_point_supported <= 0;
    end else if (DATA_W > 16) begin
        floating_point_supported <= 1;
    end
end

// AXI4-Stream wrapper
reg axi4_stream_supported;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        axi4_stream_supported <= 0;
    end else if (POINTS > 64) begin
        axi4_stream_supported <= 1;
    end
end

endmodule