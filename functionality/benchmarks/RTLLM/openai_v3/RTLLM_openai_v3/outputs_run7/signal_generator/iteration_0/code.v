`timescale 1ns/1ns

// Step 1: Module Declaration
module signal_generator (
    input clk,            // Clock signal
    input rst_n,          // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

// Step 2: Register Declaration
reg state; // State register to control waveform direction

// Step 3: Always Block for State and Waveform Control
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Condition
    if (!rst_n) begin
        wave <= 5'd0; // Reset waveform to 0
        state <= 1'b0; // Reset state to 0 (incrementing)
    end else begin
        // Step 5: Waveform Generation Logic
        case (state)
            1'b0: begin // State 0: Incrementing
                if (wave == 5'd31) begin
                    state <= 1'b1; // Transition to state 1
                end else begin
                    wave <= wave + 5'd1; // Increment waveform
                end
            end
            1'b1: begin // State 1: Decrementing
                if (wave == 5'd0) begin
                    state <= 1'b0; // Transition to state 0
                end else begin
                    wave <= wave - 5'd1; // Decrement waveform
                end
            end
        endcase
    end
end

endmodule