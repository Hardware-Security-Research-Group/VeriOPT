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

    // State Definitions
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        CALCULATE = 2'b10,
        DONE = 2'b11
    } state_t;

    // Registers and Wires
    reg [WIDTH-1:0] dividend_reg, divisor_reg;
    reg [WIDTH-1:0] partial_remainder;
    reg [WIDTH:0] counter; // Counter to control the number of iterations
    reg [1:0] state, next_state; // FSM state
    reg [WIDTH-1:0] sub_result; // Store subtraction result

    // State Machine Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            quotient <= 0;
            remainder <= 0;
            valid_out <= 0;
            done <= 0;
        end else begin
            state <= next_state;
        end
    end

    // Next State Logic and Output Logic
    always @(*) begin
        // Default assignments
        next_state = state;
        valid_out = 0;
        done = 0;
        case (state)
            IDLE: begin
                if (start && valid_in) begin
                    next_state = LOAD;
                end
            end
            LOAD: begin
                next_state = CALCULATE;
            end
            CALCULATE: begin
                if (counter == 0) begin
                    next_state = DONE;
                end
            end
            DONE: begin
                valid_out = 1;
                done = 1;
                next_state = IDLE;
            end
        endcase
    end

    // Datapath and Counter Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            dividend_reg <= 0;
            divisor_reg <= 0;
            partial_remainder <= 0;
            quotient <= 0;
            counter <= WIDTH;
        end else begin
            case (state)
                LOAD: begin
                    // Load inputs into registers
                    dividend_reg <= dividend;
                    divisor_reg <= divisor;
                    partial_remainder <= 0;
                    quotient <= 0;
                    counter <= WIDTH;
                end
                CALCULATE: begin
                    // Perform left shift and subtraction
                    partial_remainder = {partial_remainder[WIDTH-2:0], dividend_reg[WIDTH-1]};
                    dividend_reg = {dividend_reg[WIDTH-2:0], 1'b0};

                    sub_result = partial_remainder - divisor_reg;

                    if (sub_result[WIDTH-1] == 1) begin
                        // If subtraction result is negative, restore
                        quotient = {quotient[WIDTH-2:0], 1'b0};
                    end else begin
                        // If subtraction result is non-negative, set quotient bit to 1
                        partial_remainder = sub_result;
                        quotient = {quotient[WIDTH-2:0], 1'b1};
                    end

                    // Decrement counter
                    counter = counter - 1;
                end
                DONE: begin
                    // Output the final remainder
                    remainder = partial_remainder;
                end
            endcase
        end
    end

endmodule