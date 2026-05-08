`timescale 1ns/1ns

module signal_generator (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [4:0] wave  // 5-bit output waveform
);

    // Step 2: Register Declaration
    // Register to control the state (0: incrementing, 1: decrementing)
    reg state;

    // Step 3: Reset Logic and Step 4: Waveform Generation Logic
    // Always block triggered on clock positive edge or reset negative edge
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Step 3a: Reset condition: Initialize state and wave
            state <= 1'b0;
            wave <= 5'd0;
        end else begin
            // Step 4: Waveform generation logic
            case (state)
                1'b0: begin
                    // Step 4a: Incrementing state
                    wave <= wave + 1;
                    if (wave == 5'd31) 
                        // Step 4b: Transition to decrementing state
                        state <= 1'b1; 
                end
                1'b1: begin
                    // Step 4c: Decrementing state
                    wave <= wave - 1;
                    if (wave == 5'd0) 
                        // Step 4d: Transition to incrementing state
                        state <= 1'b0; 
                end
            endcase
        end
    end

endmodule