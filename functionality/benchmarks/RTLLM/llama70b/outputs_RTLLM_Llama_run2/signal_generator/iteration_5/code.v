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
                // Fix: Check if wave_reg has reached the maximum value (31)
                if (wave_reg == 31) begin 
                    // Fix: Transition to state 1 when wave_reg reaches 31
                    state <= 1;
                end else begin
                    // Fix: Increment wave_reg by 1
                    wave_reg <= wave_reg + 1; 
                end
            end
            // Step 4: Case 1 - Decrement wave
            1: begin 
                // Fix: Check if wave_reg has reached the minimum value (0)
                if (wave_reg == 0) begin 
                    // Fix: Transition to state 0 when wave_reg reaches 0
                    state <= 0;
                end else begin
                    // Fix: Decrement wave_reg by 1
                    wave_reg <= wave_reg - 1; 
                end
            end
        endcase
        // Fix: Assign wave_reg to wave after updating wave_reg
        // This ensures that the output wave is always updated with the latest value of wave_reg
        wave <= wave_reg; 
    end
end

endmodule