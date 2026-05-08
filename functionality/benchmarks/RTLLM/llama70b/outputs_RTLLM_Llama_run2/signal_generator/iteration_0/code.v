module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Register Declaration
reg state; // Declare a register to control the state of the waveform generation
reg [4:0] wave_reg; // Declare a register to represent the generated waveform

// Step 3: Always Block for State and Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the reset condition
    if (~rst_n) begin
        // Reset the state register to 0 and the wave register to 0
        state <= 0;
        wave_reg <= 0;
    end else begin
        // Step 4: Case Statement for Waveform Generation
        case (state)
            0: begin
                // If the state is 0, increment the wave by 1
                wave_reg <= wave_reg + 1;
                // If the wave reaches 31, transition the state to 1
                if (wave_reg == 31) begin
                    state <= 1;
                end
            end
            1: begin
                // If the state is 1, decrement the wave by 1
                wave_reg <= wave_reg - 1;
                // If the wave reaches 0, transition the state back to 0
                if (wave_reg == 0) begin
                    state <= 0;
                end
            end
        endcase
    end
end

// Step 5: Output Assignment
assign wave = wave_reg; // Assign the generated wave signal to the output port wave

endmodule