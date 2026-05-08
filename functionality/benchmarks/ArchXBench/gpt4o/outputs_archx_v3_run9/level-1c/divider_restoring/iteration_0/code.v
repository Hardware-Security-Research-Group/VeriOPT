module restoring_div #(
    parameter WIDTH = 16
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] dividend,
    input [WIDTH-1:0] divisor,
    output reg [WIDTH-1:0] quotient,
    output reg [WIDTH-1:0] remainder,
    output reg valid_out,
    output reg done
);

    // FSM State Definitions
    typedef enum logic [2:0] {
        IDLE = 3'b000,
        LOAD = 3'b001,
        SHIFT_LEFT = 3'b010,
        SUBTRACT = 3'b011,
        CHECK = 3'b100,
        RESTORE = 3'b101,
        OUTPUT = 3'b110
    } state_t;

    // Registers
    reg [WIDTH-1:0] dividend_reg;
    reg [WIDTH-1:0] divisor_reg;
    reg [WIDTH-1:0] quotient_reg;
    reg [WIDTH-1:0] remainder_reg;
    reg [WIDTH-1:0] temp_remainder;
    reg [3:0] count; // Assuming WIDTH <= 16
    reg [2:0] current_state, next_state;

    // IDLE State: Wait for start signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                if (start && valid_in) 
                    next_state = LOAD;
                else 
                    next_state = IDLE;
            end

            LOAD: 
                next_state = SHIFT_LEFT;

            SHIFT_LEFT: 
                next_state = SUBTRACT;

            SUBTRACT: 
                next_state = CHECK;

            CHECK: begin
                if (count != 0) 
                    next_state = SHIFT_LEFT;
                else 
                    next_state = OUTPUT;
            end

            RESTORE: begin
                if (count != 0) 
                    next_state = SHIFT_LEFT;
                else 
                    next_state = OUTPUT;
            end

            OUTPUT: 
                next_state = IDLE;

            default: 
                next_state = IDLE;
        endcase
    end

    // State machine logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset logic
            quotient_reg <= 0;
            remainder_reg <= 0;
            temp_remainder <= 0;
            count <= WIDTH;
            valid_out <= 0;
            done <= 0;
        end else begin
            case (current_state)
                LOAD: begin
                    // Load State: Initialize registers
                    dividend_reg <= dividend;
                    divisor_reg <= divisor;
                    remainder_reg <= 0;
                    quotient_reg <= 0;
                    count <= WIDTH;
                end

                SHIFT_LEFT: begin
                    // Shift Left State: Shift remainder and bring down next bit
                    remainder_reg <= {remainder_reg[WIDTH-2:0], dividend_reg[WIDTH-1]};
                    dividend_reg <= {dividend_reg[WIDTH-2:0], 1'b0};
                end

                SUBTRACT: begin
                    // Subtract State: Subtract divisor from remainder
                    temp_remainder <= remainder_reg - divisor_reg;
                end

                CHECK: begin
                    // Check State: Evaluate subtraction result
                    if (!temp_remainder[WIDTH-1]) begin
                        // Non-negative result
                        remainder_reg <= temp_remainder;
                        quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b1};
                    end else begin
                        // Negative result, go to restore
                        next_state <= RESTORE;
                    end
                    count <= count - 1;
                end

                RESTORE: begin
                    // Restore State: Restore previous remainder
                    quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b0};
                    count <= count - 1;
                end

                OUTPUT: begin
                    // Output State: Finalize outputs
                    quotient <= quotient_reg;
                    remainder <= remainder_reg;
                    valid_out <= 1;
                    done <= 1;
                end

                default: ;
            endcase
        end
    end

endmodule