module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Step 1: Define the State Encoding
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    // Registers for state and next state
    reg [2:0] state, next_state;

    // Fix: Introduce reset signal to ensure known starting state
    reg reset;
    initial begin
        reset = 1'b1;
        #1 reset = 1'b0; // De-assert reset after 1 time unit
    end

    // Corrected Step 2: State Transition Logic
    always @(*) begin
        case (state)
            S0: next_state = (x == 1'b0) ? S0 : S1; // Transition from S0
            S1: next_state = (x == 1'b0) ? S1 : S4; // Transition from S1
            S2: next_state = (x == 1'b0) ? S2 : S1; // Transition from S2
            S3: next_state = (x == 1'b0) ? S1 : S2; // Transition from S3
            S4: next_state = (x == 1'b0) ? S3 : S4; // Transition from S4
            default: next_state = S0; // Default case for safety
        endcase
    end

    // Step 3: State Update with Reset
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= y; // Fix: Initialize state with input y
        else
            state <= next_state; // Update current state to next state
    end

    // Corrected Step 4: Output Logic for z
    always @(*) begin
        case (state)
            S0, S1, S2: z = 1'b0; // Output logic for states S0, S1, S2
            S3, S4: z = 1'b1; // Output logic for states S3, S4
            default: z = 1'b0; // Default case for safety
        endcase
    end

    // Corrected Step 5: Assign Output Y0
    always @(*) begin
        Y0 = next_state[0]; // Fix: Ensure Y0 is correctly assigned to next_state[0]
    end

endmodule