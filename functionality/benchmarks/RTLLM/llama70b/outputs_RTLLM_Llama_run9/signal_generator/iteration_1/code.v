module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Define the Module and Parameters
// The module name is signal_generator, and the input ports are clk and rst_n.
// The output port is wave with a width of 5 bits.

// Step 2: Declare the Registers
reg [1:0] state; // Declare a register state to control the state of the waveform generation
reg [4:0] wave_reg; // Declare a register wave_reg with a width of 5 bits to represent the generated waveform

// Step 3: Implement the State and Waveform Generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Handle the Reset Condition
    if (~rst_n) begin
        // On reset, clear the state register to 0 and the wave register to 0
        state <= 0;
        wave_reg <= 0;
        wave <= 0;
    end else begin
        // Implement a case statement to control the state of the waveform generation
        case (state)
            0: begin
                // If the state is 0, increment the wave register by 1
                if (wave_reg == 31) begin
                    // Fix: Update wave register and output wave signal when wave_reg reaches 31
                    wave_reg <= 0;
                    state <= 1;
                    wave <= 0; // Fix: Update wave signal when wave_reg reaches 31
                end else begin
                    // Fix: Update wave register and output wave signal when wave_reg is not 31
                    wave_reg <= wave_reg + 1;
                    wave <= wave_reg + 1; // Fix: Update wave signal when wave_reg is not 31
                end
            end
            1: begin
                // If the state is 1, decrement the wave register by 1
                if (wave_reg == 0) begin
                    // Fix: Update wave register and output wave signal when wave_reg reaches 0
                    wave_reg <= 31;
                    state <= 0;
                    wave <= 31; // Fix: Update wave signal when wave_reg reaches 0
                end else begin
                    // Fix: Update wave register and output wave signal when wave_reg is not 0
                    wave_reg <= wave_reg - 1;
                    wave <= wave_reg - 1; // Fix: Update wave signal when wave_reg is not 0
                end
            end
            default: begin
                // Handle the case when the state is not 0 or 1
                state <= 0;
                wave_reg <= 0;
                wave <= 0;
            end
        endcase
    end
end

endmodule