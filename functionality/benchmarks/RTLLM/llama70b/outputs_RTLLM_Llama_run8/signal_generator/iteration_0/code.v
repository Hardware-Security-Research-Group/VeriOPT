// Step 1: Module Declaration
module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Register Declaration
reg state; // state register to control the state of the waveform generation
reg [4:0] wave_reg; // wave register to represent the generated waveform

// Step 3: Always Block for State and Waveform Update
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Condition
    if (~rst_n) begin // Reset condition
        // Clear state and wave registers on reset
        state <= 0;
        wave_reg <= 0;
    end else begin
        // Step 5: Waveform Generation
        case (state)
            0: begin
                // Increment wave by 1
                wave_reg <= wave_reg + 1;
                // Transition state to 1 if wave reaches 31
                if (wave_reg == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // Decrement wave by 1
                wave_reg <= wave_reg - 1;
                // Transition state back to 0 if wave reaches 0
                if (wave_reg == 0) begin
                    state <= 0;
                end
            end
            default: begin
                // Default state: clear state and wave registers
                state <= 0;
                wave_reg <= 0;
            end
        endcase
    end
end

// Step 6: Output Assignment
assign wave = wave_reg; // Assign wave register to output port wave

endmodule