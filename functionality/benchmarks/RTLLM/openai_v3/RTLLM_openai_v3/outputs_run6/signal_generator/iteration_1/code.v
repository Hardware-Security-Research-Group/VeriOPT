module signal_generator (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [4:0] wave // 5-bit output waveform signal
);

    // State register for controlling waveform generation
    reg state;

    // Always block for waveform generation and state management
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Clear the state and wave registers
            state <= 1'b0;
            wave <= 5'd0;
        end else begin
            // Case statement for state-based waveform generation
            case (state)
                1'b0: begin
                    // Increment Mode
                    if (wave < 5'd31) // Fix: Ensure increment until wave is less than 31
                        wave <= wave + 1'b1;
                    else
                        state <= 1'b1; // Fix: Transition to Decrement Mode when wave reaches 31
                end

                1'b1: begin
                    // Decrement Mode
                    if (wave > 5'd0) // Fix: Ensure decrement until wave is greater than 0
                        wave <= wave - 1'b1;
                    else
                        state <= 1'b0; // Fix: Transition to Increment Mode when wave reaches 0
                end
            endcase
        end
    end

endmodule