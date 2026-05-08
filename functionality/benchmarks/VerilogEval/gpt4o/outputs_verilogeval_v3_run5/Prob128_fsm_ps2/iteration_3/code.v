module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output done
);

    // Parameters for state encoding
    parameter IDLE = 2'b00;
    parameter BYTE_1 = 2'b01;
    parameter BYTE_2 = 2'b10;
    parameter BYTE_3 = 2'b11;

    // Registers for state tracking
    reg [1:0] state;
    reg [1:0] next_state;
    reg done_reg;

    // Fix: State Register Logic
    // Ensure state is properly initialized to IDLE on reset
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // Reset state to IDLE
        end else begin
            state <= next_state; // Update state to next_state
        end
    end

    // Fix: Next State Logic
    // Verify correct transitions and handle message boundaries
    always @(*) begin
        case (state)
            IDLE: begin
                if (in[3] == 1'b1)
                    next_state = BYTE_1; // Transition to BYTE_1 if in[3] is 1
                else
                    next_state = IDLE; // Remain in IDLE if in[3] is 0
            end
            BYTE_1: begin
                next_state = BYTE_2; // Transition to BYTE_2 unconditionally
            end
            BYTE_2: begin
                next_state = BYTE_3; // Transition to BYTE_3 unconditionally
            end
            BYTE_3: begin
                next_state = IDLE; // Transition back to IDLE unconditionally
            end
            default: next_state = IDLE; // Default case to handle unforeseen scenarios
        endcase
    end

    // Fix: Output Logic
    // Correctly assert done signal after BYTE_3
    always @(posedge clk) begin
        if (reset) begin
            done_reg <= 0; // Reset done_reg to 0
        end else if (state == BYTE_2 && next_state == BYTE_3) begin
            done_reg <= 1; // Assert done in the cycle after BYTE_3
        end else begin
            done_reg <= 0; // Otherwise, set done_reg to 0
        end
    end

    // Assign output
    assign done = done_reg; // Assign the value of done_reg to the output port done

endmodule