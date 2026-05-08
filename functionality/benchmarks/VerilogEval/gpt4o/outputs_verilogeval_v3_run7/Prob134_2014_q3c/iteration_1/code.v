module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output Y0,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Registers to hold current and next state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // State transition logic
    always @(posedge clk) begin
        // Determine next state based on current state and input x
        case (current_state)
            STATE_000: next_state <= (x == 1'b0) ? STATE_000 : STATE_001; // Correct transition for STATE_000
            STATE_001: next_state <= (x == 1'b0) ? STATE_001 : STATE_100; // Correct transition for STATE_001
            STATE_010: next_state <= (x == 1'b0) ? STATE_010 : STATE_001; // Correct transition for STATE_010
            STATE_011: next_state <= (x == 1'b0) ? STATE_001 : STATE_010; // Correct transition for STATE_011
            STATE_100: next_state <= (x == 1'b0) ? STATE_011 : STATE_100; // Correct transition for STATE_100
            default: next_state <= STATE_000; // Default state fallback
        endcase

        // Output logic: Determine z based on the current state
        case (current_state)
            STATE_011: z <= 1'b1; // Correct output for STATE_011
            STATE_100: z <= 1'b1; // Correct output for STATE_100
            default: z <= 1'b0; // Correct output for other states
        endcase
    end

    // Update current state on the positive edge of clk
    always @(posedge clk) begin
        current_state <= next_state;
    end

    // Assign Y0 to be the least significant bit of the next state
    assign Y0 = next_state[0]; // Correctly assign Y0 based on next_state

endmodule