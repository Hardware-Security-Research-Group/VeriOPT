module TopModule (
    input clk,
    input reset,
    input x,
    output z
);

// Parameters for state encoding
parameter STATE_000 = 3'b000;
parameter STATE_001 = 3'b001;
parameter STATE_010 = 3'b010;
parameter STATE_011 = 3'b011;
parameter STATE_100 = 3'b100;

// Register to hold the current state
reg [2:0] state;
// Register to hold the output z
reg z_reg;

// State register logic
always @(posedge clk) begin
    if (reset) begin
        // Step 2: Reset condition, set state to initial state STATE_000
        state <= STATE_000;
    end else begin
        // Step 3: State transition logic based on current state and input x
        case (state)
            STATE_000: begin
                // If x=0, stay in STATE_000, else go to STATE_001
                state <= (x == 0) ? STATE_000 : STATE_001;
            end
            STATE_001: begin
                // If x=0, stay in STATE_001, else go to STATE_100
                state <= (x == 0) ? STATE_001 : STATE_100;
            end
            STATE_010: begin
                // If x=0, stay in STATE_010, else go to STATE_001
                state <= (x == 0) ? STATE_010 : STATE_001;
            end
            STATE_011: begin
                // If x=0, go to STATE_001, else go to STATE_010
                state <= (x == 0) ? STATE_001 : STATE_010;
            end
            STATE_100: begin
                // If x=0, go to STATE_011, else stay in STATE_100
                state <= (x == 0) ? STATE_011 : STATE_100;
            end
            default: begin
                // Default case to handle unexpected situations: reset to STATE_000
                state <= STATE_000;
            end
        endcase
    end
end

// Output logic
always @(*) begin
    // Step 4: Set output z based on the current state
    case (state)
        STATE_011, STATE_100: z_reg = 1; // Output 1 for these states
        default: z_reg = 0; // Output 0 for all other states
    endcase
end

// Output assignment
assign z = z_reg; // Step 5: Assign the output

endmodule