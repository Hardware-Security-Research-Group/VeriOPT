`timescale 1ns/1ps

// Restoring Divider Module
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

    // State Definitions
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        INIT = 3'b001,
        SHIFT = 3'b010,
        SUBTRACT = 3'b011,
        CHECK = 3'b100,
        FINALIZE = 3'b101
    } state_t;

    reg [2:0] current_state, next_state;

    // Internal Registers and Wires
    reg [WIDTH-1:0] temp_remainder;
    reg [WIDTH-1:0] sub_result;
    reg [WIDTH-1:0] dividend_reg;
    reg [WIDTH-1:0] quotient_reg;
    reg [WIDTH-1:0] counter;
    wire next_bit;

    // FSM State Transitions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    // FSM Next State Logic
    always @(*) begin
        case (current_state)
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
                if (counter == WIDTH - 1) next_state = FINALIZE;
                else next_state = SHIFT;
            end

            FINALIZE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // Combinational Logic for State Actions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize Registers
            remainder <= 0;
            quotient <= 0;
            valid_out <= 0;
            done <= 0;
            counter <= 0;
            dividend_reg <= 0;
            quotient_reg <= 0;
        end else begin
            case (current_state)
                INIT: begin
                    // Initialize the registers
                    remainder <= 0;
                    quotient_reg <= 0;
                    dividend_reg <= dividend;
                    counter <= 0;
                end

                SHIFT: begin
                    // Shift the remainder and bring down the next bit
                    remainder <= {remainder[WIDTH-2:0], dividend_reg[WIDTH-1]};
                    dividend_reg <= {dividend_reg[WIDTH-2:0], 1'b0};
                end

                SUBTRACT: begin
                    // Subtract divisor from remainder
                    sub_result = remainder - divisor;
                end

                CHECK: begin
                    // Check result of subtraction
                    if (sub_result[WIDTH-1] == 1'b0) begin
                        remainder <= sub_result;
                        quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b1};
                    end else begin
                        quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b0};
                    end
                    counter <= counter + 1;
                end

                FINALIZE: begin
                    // Finalize the outputs
                    quotient <= quotient_reg;
                    valid_out <= 1'b1;
                    done <= 1'b1;
                end

                default: begin
                    valid_out <= 0;
                    done <= 0;
                end
            endcase
        end
    end

endmodule