module signal_generator(
    input clk,
    input rst_n,
    output reg [4:0] wave
);

// Step 1: Module Declaration
// Module signal_generator declared with input ports clk, rst_n and output port wave

// Step 2: Register Declaration
reg [0:0] state; // 1-bit state register to control the state of the waveform generation

// Step 3: Reset Logic and State Transition Logic
always @(posedge clk or negedge rst_n) begin
    // Step 3a: On reset, clear the state register to 0 and the wave register to 0
    if (~rst_n) begin
        state <= 0;
        wave <= 0;
    end else begin
        // Step 4: State Transition Logic
        case (state)
            0: begin // Increment wave
                // Fix: Check if wave has reached 31 before incrementing
                if (wave == 31) begin
                    // Fix: Update state to 1 when wave reaches 31, but do not increment wave
                    state <= 1;
                    wave <= wave; // Do not increment wave when state changes
                end else begin
                    state <= 0;
                    // Fix: Increment wave by 1
                    wave <= wave + 1;
                end
            end
            1: begin // Decrement wave
                // Fix: Check if wave has reached 0 before decrementing
                if (wave == 0) begin
                    // Fix: Update state to 0 when wave reaches 0, but do not decrement wave
                    state <= 0;
                    wave <= wave; // Do not decrement wave when state changes
                end else begin
                    state <= 1;
                    // Fix: Decrement wave by 1
                    wave <= wave - 1;
                end
            end
        endcase
    end
end

endmodule