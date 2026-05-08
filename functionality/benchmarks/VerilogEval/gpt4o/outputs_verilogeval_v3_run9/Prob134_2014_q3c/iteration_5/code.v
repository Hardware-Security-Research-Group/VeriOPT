module TopModule (
    input clk,
    input x,
    input [2:0] y, // Note: Clarify the intended use of this input
    output reg Y0,
    output reg z
);

    // State Register
    reg [2:0] state;
    reg [2:0] next_state;

    // Fix: Initialize the state to a known value using an initial block
    initial begin
        state = 3'b000; // Start in a known state
    end

    // Determine the next state based on the current state and input x
    always @(*) begin
        case (state)
            3'b000: next_state = (x == 0) ? 3'b000 : 3'b001;
            3'b001: next_state = (x == 0) ? 3'b001 : 3'b100;
            3'b010: next_state = (x == 0) ? 3'b010 : 3'b001;
            3'b011: next_state = (x == 0) ? 3'b001 : 3'b010;
            3'b100: next_state = (x == 0) ? 3'b011 : 3'b100;
            default: next_state = 3'b000; // Default case to handle all other states
        endcase
    end

    // Fix: Update the state on the positive edge of clk with next_state
    always @(posedge clk) begin
        state <= next_state; // Properly synchronize state updates
    end

    // Fix: Output Logic
    always @(*) begin
        case (state)
            3'b011: z = 1; // Set z to 1 for state 011
            3'b100: z = 1; // Set z to 1 for state 100
            default: z = 0; // Set z to 0 for all other states
        endcase
        // Assign Y0 to the least significant bit of the next_state
        Y0 = next_state[0]; // Ensure Y0 is derived from next_state
    end

endmodule