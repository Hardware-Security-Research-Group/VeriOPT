module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

// Parameters for state encoding
parameter STATE_A = 3'b000;
parameter STATE_B = 3'b001;
parameter STATE_C = 3'b010;
parameter STATE_D = 3'b011;
parameter STATE_E = 3'b100;
parameter STATE_F = 3'b101;

// Register declarations for current and next state
reg [2:0] state, next_state;

// Step 2: State register logic
always @(posedge clk) begin
    if (reset) begin
        // If reset is active, go to STATE_A
        state <= STATE_A;
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Step 3: Next state logic
always @(*) begin
    case (state)
        STATE_A: begin
            if (w) begin
                next_state = STATE_B; // Transition from A to B on w=1
            end else begin
                next_state = STATE_A; // Remain in A on w=0
            end
        end

        STATE_B: begin
            if (w) begin
                next_state = STATE_C; // Transition from B to C on w=1
            end else begin
                next_state = STATE_D; // Transition from B to D on w=0
            end
        end

        STATE_C: begin
            if (w) begin
                next_state = STATE_E; // Transition from C to E on w=1
            end else begin
                next_state = STATE_D; // Transition from C to D on w=0
            end
        end

        STATE_D: begin
            if (w) begin
                next_state = STATE_F; // Transition from D to F on w=1
            end else begin
                next_state = STATE_A; // Transition from D to A on w=0
            end
        end

        STATE_E: begin
            if (w) begin
                next_state = STATE_E; // Remain in E on w=1
            end else begin
                next_state = STATE_D; // Transition from E to D on w=0
            end
        end

        STATE_F: begin
            if (w) begin
                next_state = STATE_C; // Transition from F to C on w=1
            end else begin
                next_state = STATE_D; // Transition from F to D on w=0
            end
        end

        default: begin
            next_state = STATE_A; // Default to STATE_A
        end
    endcase
end

// Step 4: Output logic
always @(*) begin
    case (state)
        STATE_E, STATE_F: z = 1; // Output 1 in states E and F
        default: z = 0; // Output 0 in all other states
    endcase
end

endmodule