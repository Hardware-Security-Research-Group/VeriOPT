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

    // Step 2: State Register Logic
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // If reset is high, set state to IDLE
        end else begin
            state <= next_state; // Update state to next state
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (in[3] == 1)
                    next_state = BYTE_1; // Transition to BYTE_1 if in[3] is 1
                else
                    next_state = IDLE; // Remain in IDLE
            end
            BYTE_1: begin
                next_state = BYTE_2; // Transition to BYTE_2
            end
            BYTE_2: begin
                next_state = BYTE_3; // Transition to BYTE_3
            end
            BYTE_3: begin
                next_state = IDLE; // Transition back to IDLE
            end
            default: next_state = IDLE; // Default case to handle unforeseen scenarios
        endcase
    end

    // Step 4: Output Logic
    always @(posedge clk) begin
        if (reset) begin
            done_reg <= 0; // Reset done_reg to 0
        end else if (state == BYTE_3) begin
            done_reg <= 1; // Set done_reg to 1 in the cycle after BYTE_3
        end else begin
            done_reg <= 0; // Otherwise, set done_reg to 0
        end
    end

    // Step 5: Assign output
    assign done = done_reg; // Assign the value of done_reg to the output port done

endmodule