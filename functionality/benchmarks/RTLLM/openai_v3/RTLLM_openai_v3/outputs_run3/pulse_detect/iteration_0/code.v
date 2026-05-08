`timescale 1ns/1ns

// Step 1: Define the pulse_detect module with specified ports
module pulse_detect(
    input clk,           // Clock signal
    input rst_n,         // Active low reset signal
    input data_in,       // One-bit input signal
    output reg data_out  // Output signal indicating the presence of pulses
);

// Step 2: Define state parameters
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // Detected transition from 0 to 1
parameter s2 = 2'b10; // Detected transition from 1 to 0 (end of pulse)

// Step 2: Register to keep track of the current state
reg [1:0] state;

// Step 3: Always block for state transitions
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Reset condition - set initial state and output to 0
        state <= s0;
        data_out <= 0;
    end else begin
        // Step 5: State transition logic
        case (state)
            s0: begin
                // Transition logic for state s0
                if (data_in == 1)
                    state <= s1;
                data_out <= 0; // Output logic in state s0
            end
            s1: begin
                // Transition logic for state s1
                if (data_in == 0)
                    state <= s2;
                data_out <= 0; // Output logic in state s1
            end
            s2: begin
                // Transition logic for state s2
                if (data_in == 1)
                    state <= s1;
                else
                    state <= s0;
                // Step 6: Output logic for s2
                data_out <= 1;
            end
            default: begin
                // Default case to handle unexpected states
                state <= s0;
                data_out <= 0;
            end
        endcase
    end
end

endmodule