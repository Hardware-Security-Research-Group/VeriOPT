module TopModule (
    input clk,
    input x,
    input [2:0] y,
    output reg Y0,
    output reg z
);

    // Step 2: State Register
    reg [2:0] state;

    // Step 3: Next State Logic
    reg [2:0] next_state;

    // Step 4: Determine the next state based on the current state and input x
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

    // Step 5: Update the state on the positive edge of clk
    always @(posedge clk) begin
        state <= next_state;
    end

    // Step 6: Output Logic
    always @(*) begin
        case (state)
            3'b011: z = 1;
            3'b100: z = 1;
            default: z = 0;
        endcase
        // Assign Y0 to the least significant bit of the next_state
        Y0 = next_state[0];
    end

endmodule