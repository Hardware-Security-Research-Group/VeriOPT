`timescale 1ns/1ps

// Main module for Restoring Divider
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

    // State encoding for FSM
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        CALCULATE = 2'b10,
        DONE = 2'b11
    } state_t;

    state_t state, next_state;

    // Registers for internal operations
    reg [WIDTH-1:0] dividend_reg;
    reg [WIDTH-1:0] divisor_reg;
    reg [WIDTH:0] temp_remainder; // One extra bit for potential negative
    reg [4:0] counter; // Counter for loop iteration

    // FSM: State Transition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // FSM: Next State Logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start && valid_in)
                    next_state = LOAD;
                else
                    next_state = IDLE;
            end
            LOAD: begin
                next_state = CALCULATE;
            end
            CALCULATE: begin
                if (counter == WIDTH)
                    next_state = DONE;
                else
                    next_state = CALCULATE;
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end

    // Datapath Operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            quotient <= 0;
            remainder <= 0;
            valid_out <= 0;
            done <= 0;
            counter <= 0;
            temp_remainder <= 0;
            dividend_reg <= 0;
            divisor_reg <= 0;
        end else begin
            case (state)
                LOAD: begin
                    // Load dividend and divisor
                    dividend_reg <= dividend;
                    divisor_reg <= divisor;
                    temp_remainder <= 0;
                    counter <= 0;
                    quotient <= 0;
                end
                CALCULATE: begin
                    // Left Shift Operation and Bring Down Next Bit
                    temp_remainder <= {temp_remainder[WIDTH-1:0], dividend_reg[WIDTH-1]};
                    dividend_reg <= {dividend_reg[WIDTH-2:0], 1'b0};

                    // Subtraction Operation
                    if (temp_remainder >= divisor_reg) begin
                        temp_remainder <= temp_remainder - divisor_reg;
                        quotient <= {quotient[WIDTH-2:0], 1'b1};
                    end else begin
                        quotient <= {quotient[WIDTH-2:0], 1'b0};
                    end

                    // Increment Counter
                    counter <= counter + 1;
                end
                DONE: begin
                    // Set remainder and valid output
                    remainder <= temp_remainder[WIDTH-1:0];
                    valid_out <= 1;
                    done <= 1;
                end
            endcase
        end
    end

endmodule