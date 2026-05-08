module TopModule(
    input clk,         // Clock signal
    input x,           // Input signal
    input [2:0] y,     // 3-bit input signal representing the current state
    output wire Y0,    // Output representing the 0th bit of the next state
    output reg z       // Output signal based on the current state
);

    // Fix: Define State Registers
    reg [2:0] state;       // Register to hold the current state
    reg [2:0] next_state;  // Register to compute the next state

    // Fix: Implement State Transition Logic
    always @(posedge clk) begin
        state <= next_state;  // Update the current state to the next state on the rising edge of clk
    end

    // Fix: Define Next State Logic
    always @(*) begin
        case (state)
            3'b000: next_state = (x == 0) ? 3'b000 : 3'b001;  // Corrected transition logic for state 000
            3'b001: next_state = (x == 0) ? 3'b001 : 3'b100;  // Corrected transition logic for state 001
            3'b010: next_state = (x == 0) ? 3'b010 : 3'b001;  // Corrected transition logic for state 010
            3'b011: next_state = (x == 0) ? 3'b001 : 3'b010;  // Corrected transition logic for state 011
            3'b100: next_state = (x == 0) ? 3'b011 : 3'b100;  // Corrected transition logic for state 100
            default: next_state = 3'b000;                      // Default state
        endcase
    end

    // Fix: Define Output Logic
    always @(*) begin
        case (state)
            3'b000: z = 0;  // Corrected output logic for state 000
            3'b001: z = 0;  // Corrected output logic for state 001
            3'b010: z = 0;  // Corrected output logic for state 010
            3'b011: z = 1;  // Corrected output logic for state 011
            3'b100: z = 1;  // Corrected output logic for state 100
            default: z = 0; // Default output
        endcase
    end

    // Fix: Assign Output Y0
    assign Y0 = next_state[0];  // Ensure Y0 is assigned as the 0th bit of next_state

endmodule