module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output wire Y0,
    output reg z
);

    // Registers to hold the current and next states
    reg [2:0] state;
    reg [2:0] next_state;

    // Assign Y0 as the least significant bit of the next_state
    assign Y0 = next_state[0];

    // Fix: Initialize the state to a known value
    initial state = 3'b000;

    // State Register: Update the current state at every positive edge of the clock
    always @(posedge clk) begin
        state <= next_state;
    end

    // Next State Logic: Determine the next state based on current state and input x
    always @(*) begin
        case (state)
            3'b000: begin
                if (x == 0)
                    next_state = 3'b000;  // Transition to 000
                else
                    next_state = 3'b001;  // Transition to 001
            end
            3'b001: begin
                if (x == 0)
                    next_state = 3'b001;  // Transition to 001
                else
                    next_state = 3'b100;  // Transition to 100
            end
            3'b010: begin
                if (x == 0)
                    next_state = 3'b010;  // Transition to 010
                else
                    next_state = 3'b001;  // Transition to 001
            end
            3'b011: begin
                if (x == 0)
                    next_state = 3'b001;  // Transition to 001
                else
                    next_state = 3'b010;  // Transition to 010
            end
            3'b100: begin
                if (x == 0)
                    next_state = 3'b011;  // Transition to 011
                else
                    next_state = 3'b100;  // Transition to 100
            end
            default: next_state = 3'b000;  // Default case to handle unexpected situations
        endcase
    end

    // Output Logic: Determine the output z based on the current state
    always @(*) begin
        case (state)
            3'b011: z = 1;  // Set z to 1 for state 011
            3'b100: z = 1;  // Set z to 1 for state 100
            default: z = 0; // Set z to 0 for all other states
        endcase
    end

endmodule