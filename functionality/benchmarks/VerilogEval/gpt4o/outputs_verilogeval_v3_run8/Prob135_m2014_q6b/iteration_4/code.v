module TopModule(
    input clk,          // Dedicated clock input
    input rst_n,        // Reset input for initialization
    input [2:0] y,      // Now considered for state transitions
    input w,
    output Y1
);

    // State Register Declaration
    reg [2:0] current_state, next_state;

    // Output Logic
    assign Y1 = current_state[1];

    // Current State Logic with reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= 3'b000; // Reset to state A
        else
            current_state <= next_state;
    end

    // Next-State Logic incorporating `y`
    always @(*) begin
        case (current_state)
            3'b000: next_state = (y == 3'b000) ? 3'b001 : 3'b000; // State A
            3'b001: next_state = (y == 3'b001) ? 3'b010 : 3'b011; // State B
            3'b010: next_state = (y == 3'b010) ? 3'b100 : 3'b011; // State C
            3'b011: next_state = (y == 3'b011) ? 3'b101 : 3'b000; // State D
            3'b100: next_state = (y == 3'b100) ? 3'b100 : 3'b011; // State E
            3'b101: next_state = (y == 3'b101) ? 3'b010 : 3'b011; // State F
            default: next_state = 3'b000; // Default state A
        endcase
    end

endmodule