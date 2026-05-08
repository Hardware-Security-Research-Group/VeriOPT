module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Define State Parameters
    parameter S0 = 3'b000;
    parameter S1 = 3'b001;
    parameter S2 = 3'b010;
    parameter S3 = 3'b011;
    parameter S4 = 3'b100;

    // Register Declaration
    reg [2:0] current_state, next_state;

    // Fix: Use synchronous reset to initialize the current_state
    always @(posedge clk) begin
        if (y == 3'b000) begin  // Using y as a reset condition for demonstration
            current_state <= S0;
        end else begin
            current_state <= next_state;
        end
    end

    // State Transition Logic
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

    // Output Logic
    always @(*) begin
        // Fix: Set output z based on the current state
        case (current_state)
            S0, S1, S2: z = 0;
            S3, S4: z = 1;
            default: z = 0; // Default case for unforeseen states
        endcase
    end

    // Assign Output Y0
    always @(*) begin
        // Fix: Y0 is the least significant bit of the next state
        Y0 = next_state[0];
    end

endmodule