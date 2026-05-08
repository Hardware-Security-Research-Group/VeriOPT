module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Module Declaration
// Module signal_generator declared with input ports clk, rst_n and output port wave

// Step 2: Register Declaration
reg [0:0] state; // 1-bit state register to control the state of the waveform generation
reg [4:0] wave_reg; // 5-bit register to represent the generated waveform

// Step 3: Reset Logic
always @(posedge clk or negedge rst_n) begin
    // Step 3a: On reset, clear the state register to 0 and the wave register to 0
    if (~rst_n) begin
        state <= 0;
        wave_reg <= 0;
    end else begin
        // Step 4: State Transition Logic
        case (state)
            0: begin // Increment wave
                // Step 4a: If state is 0, increment the wave register by 1
                wave_reg <= wave_reg + 1;
                // Step 4b: If wave reaches 31, transition the state to 1
                if (wave_reg == 31) begin
                    state <= 1;
                end
            end
            1: begin // Decrement wave
                // Step 4c: If state is 1, decrement the wave register by 1
                wave_reg <= wave_reg - 1;
                // Step 4d: If wave reaches 0, transition the state back to 0
                if (wave_reg == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

// Step 5: Waveform Generation
always @(*) begin
    // Step 5a: Assign the value of wave_reg to the output wave
    wave <= wave_reg;
end

endmodule