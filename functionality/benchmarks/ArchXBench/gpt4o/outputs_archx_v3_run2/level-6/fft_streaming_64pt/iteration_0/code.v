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
    output reg [DATA_W+GROWTH-1:0] real_out,
    output reg [DATA_W+GROWTH-1:0] imag_out,
    output reg valid_out,
    output reg last_out,
    output reg done
);

    // Internal parameters
    localparam STAGES = 6; // log2(64) = 6
    localparam ADDR_W = 6; // Address width for 64-point FFT

    // Internal registers and wires
    reg [DATA_W-1:0] real_in_reg, imag_in_reg;
    reg [DATA_W+GROWTH-1:0] stage_real [0:STAGES-1][0:POINTS-1];
    reg [DATA_W+GROWTH-1:0] stage_imag [0:STAGES-1][0:POINTS-1];
    reg [DATA_W+GROWTH-1:0] twiddle_real [0:POINTS/2-1];
    reg [DATA_W+GROWTH-1:0] twiddle_imag [0:POINTS/2-1];
    reg valid_stage [0:STAGES-1];
    reg last_stage [0:STAGES-1];
    reg [ADDR_W-1:0] counter;
    reg done_reg;
    
    // Step 1: Input Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            real_in_reg <= 0;
            imag_in_reg <= 0;
        end else if (valid_in) begin
            real_in_reg <= real_in;
            imag_in_reg <= imag_in;
        end
    end

    // Step 2: Stage Setup
    initial begin
        // Initialize twiddle factors
        // Here, twiddle_real and twiddle_imag should be filled with precomputed values
        integer i;
        for (i = 0; i < POINTS/2; i = i + 1) begin
            // These are example placeholder values. Replace with actual twiddle factor values.
            twiddle_real[i] = 16'h0000; // Example value
            twiddle_imag[i] = 16'h0000; // Example value
        end
    end

    // Step 3: FFT Computation
    genvar stage, index;
    generate
        for (stage = 0; stage < STAGES; stage = stage + 1) begin: fft_stages
            for (index = 0; index < POINTS; index = index + 2) begin: butterflies
                always @(posedge clk or posedge rst) begin
                    if (rst) begin
                        stage_real[stage][index] <= 0;
                        stage_imag[stage][index] <= 0;
                        stage_real[stage][index+1] <= 0;
                        stage_imag[stage][index+1] <= 0;
                    end else begin
                        // Perform radix-2 butterfly operations
                        // Temporary variables for butterfly calculations
                        reg signed [DATA_W+GROWTH-1:0] temp_real, temp_imag;
                        reg signed [DATA_W+GROWTH-1:0] tw_real, tw_imag;

                        // Load twiddle factors
                        tw_real = twiddle_real[index >> (STAGES - stage - 1)];
                        tw_imag = twiddle_imag[index >> (STAGES - stage - 1)];

                        // Butterfly computations
                        temp_real = stage_real[stage][index] - stage_real[stage][index+1];
                        temp_imag = stage_imag[stage][index] - stage_imag[stage][index+1];

                        // Complex multiplication with twiddle factors
                        stage_real[stage][index] <= stage_real[stage][index] + stage_real[stage][index+1];
                        stage_imag[stage][index] <= stage_imag[stage][index] + stage_imag[stage][index+1];

                        stage_real[stage][index+1] <= (temp_real * tw_real - temp_imag * tw_imag) >> GROWTH;
                        stage_imag[stage][index+1] <= (temp_real * tw_imag + temp_imag * tw_real) >> GROWTH;
                    end
                end
            end
        end
    endgenerate

    // Step 4: Pipeline Control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            valid_stage[0] <= 0;
            last_stage[0] <= 0;
        end else if (valid_in) begin
            counter <= counter + 1;
            valid_stage[0] <= valid_in;
            last_stage[0] <= last_in;
        end
    end

    // Propagate valid and last signals through stages
    generate
        for (stage = 1; stage < STAGES; stage = stage + 1) begin: control_stages
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    valid_stage[stage] <= 0;
                    last_stage[stage] <= 0;
                end else begin
                    valid_stage[stage] <= valid_stage[stage-1];
                    last_stage[stage] <= last_stage[stage-1];
                end
            end
        end
    endgenerate

    // Step 5: Output Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            real_out <= 0;
            imag_out <= 0;
            valid_out <= 0;
            last_out <= 0;
            done_reg <= 0;
        end else begin
            real_out <= stage_real[STAGES-1][counter];
            imag_out <= stage_imag[STAGES-1][counter];
            valid_out <= valid_stage[STAGES-1];
            last_out <= last_stage[STAGES-1];
            done_reg <= (counter == POINTS-1);
        end
    end

    // Step 6: Bit-Reverse Reordering (if necessary)
    // This step requires additional logic for bit-reversed addressing if required by the FFT algorithm

    // Assign done signal
    assign done = done_reg;

endmodule