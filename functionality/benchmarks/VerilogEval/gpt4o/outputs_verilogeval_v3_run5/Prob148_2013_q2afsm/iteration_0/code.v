module TopModule (
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

    // Step 2: Define state codes
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 1: Define state registers
    reg [1:0] current_state, next_state;

    // Step 3: State transition on clock edge
    always @(posedge clk) begin
        if (!resetn) begin
            // Step 6: Synchronous reset to STATE_A
            current_state <= STATE_A;
        end else begin
            current_state <= next_state;
        end
    end

    // Step 4: State table logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                if (r[0] == 1)
                    next_state = STATE_B; // r0 has highest priority
                else if (r[1] == 1)
                    next_state = STATE_C; // r1 has next priority
                else if (r[2] == 1)
                    next_state = STATE_D; // r2 has lowest priority
                else
                    next_state = STATE_A;
            end
            STATE_B: begin
                if (r[0] == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_B;
            end
            STATE_C: begin
                if (r[1] == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_C;
            end
            STATE_D: begin
                if (r[2] == 0)
                    next_state = STATE_A;
                else
                    next_state = STATE_D;
            end
            default: next_state = STATE_A;
        endcase
    end

    // Step 5: Output logic for g signals
    always @(*) begin
        case (current_state)
            STATE_B: g = 3'b001; // Grant to device 0
            STATE_C: g = 3'b010; // Grant to device 1
            STATE_D: g = 3'b100; // Grant to device 2
            default: g = 3'b000; // No grant
        endcase
    end

endmodule