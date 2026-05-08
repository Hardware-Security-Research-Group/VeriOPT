module TopModule (
    input clk,         // Clock signal
    input resetn,      // Synchronous active low reset
    input x,           // Input from the motor
    input y,           // Input from the motor
    output reg f,      // Output to control the motor
    output reg g       // Output to control the motor
);

    // Define states using parameters
    parameter STATE_A = 3'b000; // Initial state
    parameter STATE_B = 3'b001; // Set f = 1 for one clock cycle
    parameter STATE_C = 3'b010; // Monitor x for sequence 1, 0, 1
    parameter STATE_D = 3'b011; // Set g = 1 if sequence is detected
    parameter STATE_E = 3'b100; // Monitor y for value 1 within two cycles
    parameter STATE_F = 3'b101; // Set g = 1 permanently
    parameter STATE_G = 3'b110; // Set g = 0 permanently

    // Register declarations
    reg [2:0] state;       // Current state of the FSM
    reg [2:0] x_history;   // Track the last three values of x
    reg [1:0] cycle_count; // Count clock cycles while monitoring y

    // State transition and output logic
    always @(posedge clk) begin
        if (!resetn) begin
            // Reset condition: Initialize state and outputs
            state <= STATE_A;
            x_history <= 3'b000;
            cycle_count <= 2'b00;
            f <= 1'b0;
            g <= 1'b0;
        end else begin
            case (state)
                STATE_A: begin
                    // Transition from STATE_A to STATE_B when reset is de-asserted
                    state <= STATE_B;
                end
                STATE_B: begin
                    // Set f = 1 for one clock cycle, then transition to STATE_C
                    f <= 1'b1;
                    state <= STATE_C;
                end
                STATE_C: begin
                    // Reset f after one cycle
                    f <= 1'b0;
                    // Monitor x for sequence 1, 0, 1
                    x_history <= {x_history[1:0], x}; // Shift x into history
                    if (x_history == 3'b101) begin
                        state <= STATE_D; // Sequence detected, transition to STATE_D
                    end
                end
                STATE_D: begin
                    // Set g = 1 and transition to STATE_E
                    g <= 1'b1;
                    state <= STATE_E;
                    cycle_count <= 2'b00; // Reset cycle count
                end
                STATE_E: begin
                    // Monitor y for value 1 within two cycles
                    if (y == 1'b1) begin
                        state <= STATE_F; // y = 1, transition to STATE_F
                    end else if (cycle_count == 2'b01) begin
                        state <= STATE_G; // y != 1 within two cycles, transition to STATE_G
                    end else begin
                        cycle_count <= cycle_count + 1'b1; // Increment cycle count
                    end
                end
                STATE_F: begin
                    // Maintain g = 1 permanently
                    g <= 1'b1;
                end
                STATE_G: begin
                    // Maintain g = 0 permanently
                    g <= 1'b0;
                end
                default: begin
                    // Default case for safety, reset to STATE_A
                    state <= STATE_A;
                end
            endcase
        end
    end

endmodule