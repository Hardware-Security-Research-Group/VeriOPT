module TopModule (
    input clk,
    input reset,
    input x,
    output reg z
);

    // Parameters: Define states using 3-bit binary codes
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Registers: Declare current_state and next_state
    reg [2:0] current_state;
    reg [2:0] next_state;

    // Step 2: State Register Initialization
    always @(posedge clk) begin
        if (reset) begin
            // If reset is high, set current_state to STATE_000
            current_state <= STATE_000;
        end else begin
            // Otherwise, update current_state to next_state
            current_state <= next_state;
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        // Determine next_state based on current_state and x
        case (current_state)
            STATE_000: next_state = (x == 0) ? STATE_000 : STATE_001;
            STATE_001: next_state = (x == 0) ? STATE_001 : STATE_100;
            STATE_010: next_state = (x == 0) ? STATE_010 : STATE_001;
            STATE_011: next_state = (x == 0) ? STATE_001 : STATE_010;
            STATE_100: next_state = (x == 0) ? STATE_011 : STATE_100;
            default: next_state = STATE_000; // Default case
        endcase
    end

    // Step 4: Output Logic
    always @(*) begin
        // Set output z based on current_state
        case (current_state)
            STATE_000, STATE_001, STATE_010: z = 0;
            STATE_011, STATE_100: z = 1;
            default: z = 0; // Default case
        endcase
    end

endmodule