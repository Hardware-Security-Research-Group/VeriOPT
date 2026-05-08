module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Step 2: Define State Parameters
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    // Step 3: Register Declaration
    reg [2:0] current_state, next_state;

    // Fix: Initialize the current_state to the initial state S0
    initial begin
        current_state = S0; // Start in the initial state S0
    end

    // Step 4: State Transition Logic (Next State Logic)
    always @(posedge clk) begin
        // Update current state to next state on clock edge
        current_state <= next_state;
    end

    always @(*) begin
        // Determine next state based on current state and input x
        case (current_state)
            S0: next_state = (x == 0) ? S0 : S1;
            S1: next_state = (x == 0) ? S1 : S4;
            S2: next_state = (x == 0) ? S2 : S1;
            S3: next_state = (x == 0) ? S1 : S2;
            S4: next_state = (x == 0) ? S3 : S4;
            default: next_state = S0; // Default case to handle unforeseen states
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        // Fix: Set output z based on the current state
        case (current_state)
            S0, S1, S2: z = 0;
            S3, S4: z = 1;
            default: z = 0; // Default case for unforeseen states
        endcase
    end

    // Step 6: Assign Output Y0
    always @(*) begin
        // Fix: Y0 is the least significant bit of the next state
        Y0 = next_state[0];
    end

endmodule