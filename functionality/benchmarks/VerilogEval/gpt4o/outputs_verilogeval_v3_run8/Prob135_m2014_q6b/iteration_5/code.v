module TopModule(
    input clk,          // Dedicated clock input
    input rst_n,        // Reset input for initialization
    input [2:0] y,      // State encoding
    input w,
    output reg Y1       // Y1 should be a reg to store state output
);

    // State Register Declaration
    reg [2:0] current_state, next_state;

    // Output Logic
    always @(*) begin
        Y1 = current_state[1]; // Fix: Output Y1 based on current_state
    end

    // Current State Logic with reset
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            current_state <= 3'b000; // Reset to state A
        else
            current_state <= next_state;
    end

    // Corrected Next-State Logic
    always @(*) begin
        case (current_state)
            3'b000: next_state = w ? 3'b000 : 3'b001; // State A
            3'b001: next_state = w ? 3'b011 : 3'b010; // State B
            3'b010: next_state = w ? 3'b011 : 3'b100; // State C
            3'b011: next_state = w ? 3'b000 : 3'b101; // State D
            3'b100: next_state = w ? 3'b011 : 3'b100; // State E
            3'b101: next_state = w ? 3'b011 : 3'b010; // State F
            default: next_state = 3'b000; // Default state A
        endcase
    end

endmodule