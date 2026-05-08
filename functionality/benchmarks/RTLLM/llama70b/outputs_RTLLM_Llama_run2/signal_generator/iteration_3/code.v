// Step 1: Declare the module and its ports
module signal_generator (
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 2: Define the registers and variables
// state: 1-bit register to control the state of the waveform generation
// wave_reg: 5-bit register to represent the generated waveform
reg [0:0] state; 
reg [4:0] wave_reg;

// Step 3: Implement the always block for state and waveform generation
always @(posedge clk or negedge rst_n) begin
    // Step 3a: On reset, clear the state and wave registers to 0
    if (~rst_n) begin 
        state <= 0; // Clear state register to 0
        wave_reg <= 0; // Clear wave register to 0
        wave <= 0; // Clear wave register to 0
    end else begin
        // Step 3b: Use a case statement to control the waveform generation based on the current state
        case (state)
            // Step 4: Case 0 - Increment wave
            0: begin 
                wave_reg <= wave_reg + 1; // Increment wave
                // Step 4a: Transition to state 1 if wave reaches 31
                if (wave_reg == 31) begin 
                    state <= 1;
                end
            end
            // Step 4: Case 1 - Decrement wave
            1: begin 
                wave_reg <= wave_reg - 1; // Decrement wave
                // Step 4b: Transition to state 0 if wave reaches 0
                if (wave_reg == 0) begin 
                    state <= 0;
                end
            end
        endcase
        // Fix: Assign wave_reg to wave after updating wave_reg
        // This ensures that the output wave is always updated with the latest value of wave_reg
        wave <= wave_reg; 
    end
end

endmodule