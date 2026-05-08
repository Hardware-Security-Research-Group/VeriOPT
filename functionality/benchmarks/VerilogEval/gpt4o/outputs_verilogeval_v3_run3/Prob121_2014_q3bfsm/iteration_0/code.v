module TopModule (
    input wire clk,
    input wire reset,
    input wire x,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_000 = 3'b000;
    parameter STATE_001 = 3'b001;
    parameter STATE_010 = 3'b010;
    parameter STATE_011 = 3'b011;
    parameter STATE_100 = 3'b100;

    // Register to hold the current state
    reg [2:0] state;

    // Step 2: State Register Logic
    // Always block sensitive to positive edge of clock and synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous active high reset
            state <= STATE_000;
        end else begin
            // Step 3: Next State Logic
            // Determine next state based on current state and input x
            case (state)
                STATE_000: state <= (x == 1'b0) ? STATE_000 : STATE_001;
                STATE_001: state <= (x == 1'b0) ? STATE_001 : STATE_100;
                STATE_010: state <= (x == 1'b0) ? STATE_010 : STATE_001;
                STATE_011: state <= (x == 1'b0) ? STATE_001 : STATE_010;
                STATE_100: state <= (x == 1'b0) ? STATE_011 : STATE_100;
                default: state <= STATE_000; // Default case to handle unexpected values
            endcase
        end
    end

    // Step 4: Output Logic
    // Assign output z based on the current state
    always @(*) begin
        case (state)
            STATE_011, STATE_100: z = 1'b1;
            default: z = 1'b0; // For states 000, 001, 010
        endcase
    end

endmodule