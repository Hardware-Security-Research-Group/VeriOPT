module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Declare the module and its ports
// Module signal_generator is declared with input ports clk and rst_n, and output port wave

// Step 2: Define the registers and parameters
// Define the maximum value of the waveform
parameter MAX_VALUE = 5'd31;

// Define the state register
reg [1:0] state; // Fix: Define state as a 2-bit register

// Step 3: Implement the reset logic
// Step 4: Implement the waveform generation logic
// Step 5: Update the waveform and state registers
always @(posedge clk or negedge rst_n) begin
    // Fix: Check for reset condition and update state and wave registers accordingly
    if (~rst_n) begin
        // Reset the state and wave registers to 0
        state <= 2'd0; // Fix: Initialize state to 0
        wave <= 5'd0; // Fix: Initialize wave to 0
    end else if (posedge clk) begin
        // Fix: Implement the waveform generation logic on the rising edge of the clk signal
        case (state)
            2'd0: begin
                // If the state is 0, increment the wave by 1
                wave <= wave + 1;
                // If the wave reaches 31, transition the state to 1
                if (wave == MAX_VALUE) begin
                    state <= 2'd1;
                end else begin
                    state <= 2'd0;
                end
            end
            2'd1: begin
                // If the state is 1, decrement the wave by 1
                wave <= wave - 1;
                // If the wave reaches 0, transition the state back to 0
                if (wave == 5'd0) begin
                    state <= 2'd0;
                end else begin
                    state <= 2'd1;
                end
            end
            default: begin
                // Handle unexpected values of the state register
                $display("Error: Unexpected state value %d", state);
                state <= 2'd0;
                wave <= 5'd0;
            end
        endcase
    end
end

endmodule