`timescale 1ns / 1ps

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

    // FSM State Definition
    typedef enum logic [2:0] {
        IDLE    = 3'd0,
        INIT    = 3'd1,
        SHIFT   = 3'd2,
        SUBTRACT = 3'd3,
        CHECK   = 3'd4,
        RESTORE = 3'd5,
        UPDATE  = 3'd6,
        DONE    = 3'd7
    } state_t;

    // Registers for FSM and Counters
    state_t state, next_state;
    reg [WIDTH-1:0] remainder_reg;
    reg [WIDTH-1:0] quotient_reg;
    reg [$clog2(WIDTH):0] counter;  // Counter to track N cycles

    // Step 1: FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // State Transition Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start && valid_in) next_state = INIT;
                else next_state = IDLE;
            end
            INIT: begin
                next_state = SHIFT;
            end
            SHIFT: begin
                next_state = SUBTRACT;
            end
            SUBTRACT: begin
                next_state = CHECK;
            end
            CHECK: begin
                if (counter == WIDTH) next_state = DONE;
                else if (remainder_reg[WIDTH]) next_state = RESTORE;
                else next_state = UPDATE;
            end
            RESTORE: begin
                next_state = SHIFT;
            end
            UPDATE: begin
                next_state = SHIFT;
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end

    // Step 3: Datapath Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            remainder_reg <= 0;
            quotient_reg <= 0;
            counter <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            case (state)
                INIT: begin
                    remainder_reg <= { {WIDTH{1'b0}}, dividend[WIDTH-1] };
                    quotient_reg <= 0;
                    counter <= 0;
                end
                SHIFT: begin
                    remainder_reg <= {remainder_reg[WIDTH-2:0], dividend[WIDTH-1-counter]};
                    counter <= counter + 1;
                end
                SUBTRACT: begin
                    remainder_reg <= remainder_reg - divisor;
                end
                CHECK: begin
                    // No action needed, handled in RESTORE and UPDATE
                end
                RESTORE: begin
                    remainder_reg <= remainder_reg + divisor;
                    quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b0};
                end
                UPDATE: begin
                    quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b1};
                end
                DONE: begin
                    remainder <= remainder_reg[WIDTH-1:0];
                    quotient <= quotient_reg;
                    valid_out <= 1;
                    done <= 1;
                end
            endcase
        end
    end

endmodule