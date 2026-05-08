module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Step 2: State Encoding
    localparam STATE_000 = 3'b000;
    localparam STATE_001 = 3'b001;
    localparam STATE_010 = 3'b010;
    localparam STATE_011 = 3'b011;
    localparam STATE_100 = 3'b100;

    // Step 3: State Register
    reg [2:0] state_reg; // Holds the current state
    reg [2:0] next_state; // Used to determine the next state

    // Step 4: Next State Logic
    always @(*) begin
        case (state_reg)
            STATE_000: next_state = (x == 1'b0) ? STATE_000 : STATE_001;
            STATE_001: next_state = (x == 1'b0) ? STATE_001 : STATE_100;
            STATE_010: next_state = (x == 1'b0) ? STATE_010 : STATE_001;
            STATE_011: next_state = (x == 1'b0) ? STATE_001 : STATE_010;
            STATE_100: next_state = (x == 1'b0) ? STATE_011 : STATE_100;
            default: next_state = STATE_000; // Default case to handle unexpected states
        endcase
    end

    // Update the state register at the positive edge of the clock
    always @(posedge clk) begin
        state_reg <= next_state;
    end

    // Step 5: Output Logic
    always @(*) begin
        case (state_reg)
            STATE_000, STATE_001, STATE_010: z = 1'b0;
            STATE_011, STATE_100: z = 1'b1;
            default: z = 1'b0; // Default case to handle unexpected states
        endcase
    end

    // Step 6: Output Y0
    always @(*) begin
        Y0 = next_state[0]; // Assign the least significant bit of next_state to Y0
    end

endmodule