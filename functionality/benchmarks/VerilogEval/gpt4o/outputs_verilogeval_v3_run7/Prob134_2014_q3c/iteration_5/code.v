module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    reg [2:0] current_state; // Register for current state
    reg [2:0] next_state;    // Register for next state logic

    // State transition and output logic
    always @(posedge clk) begin
        // Determine next state based on current state (y) and input x
        case (current_state)
            STATE_000: next_state <= (x == 1'b0) ? STATE_000 : STATE_001;
            STATE_001: next_state <= (x == 1'b0) ? STATE_001 : STATE_100;
            STATE_010: next_state <= (x == 1'b0) ? STATE_010 : STATE_001;
            STATE_011: next_state <= (x == 1'b0) ? STATE_001 : STATE_010;
            STATE_100: next_state <= (x == 1'b0) ? STATE_011 : STATE_100;
            default: next_state <= STATE_000; // Default state fallback
        endcase

        // Output logic: Determine z based on the current state (y)
        case (current_state)
            STATE_011: z <= 1'b1;
            STATE_100: z <= 1'b1;
            default: z <= 1'b0;
        endcase

        // Update current state
        current_state <= next_state;
    end

    // Assign Y0 to be the least significant bit of the next state
    always @(posedge clk) begin
        Y0 <= next_state[0];
    end

    // Initial block to set initial state
    initial begin
        current_state = STATE_000; // Set initial state
    end

endmodule