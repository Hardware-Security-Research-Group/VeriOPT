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

    // FSM state encoding
    localparam IDLE = 2'b00;
    localparam INIT = 2'b01;
    localparam DIVIDE = 2'b10;
    localparam DONE = 2'b11;

    reg [1:0] state; // Current state
    reg [WIDTH-1:0] reg_dividend; // Register to hold the dividend
    reg [WIDTH-1:0] reg_divisor; // Register to hold the divisor
    reg [WIDTH:0] partial_remainder; // Partial remainder with one extra bit
    reg [WIDTH-1:0] counter; // Iteration counter

    // Shifted divisor for subtraction
    wire [WIDTH:0] shifted_divisor;
    assign shifted_divisor = {1'b0, reg_divisor}; // Align divisor for subtraction

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers
            state <= IDLE;
            quotient <= 0;
            remainder <= 0;
            valid_out <= 0;
            done <= 0;
            reg_dividend <= 0;
            reg_divisor <= 0;
            partial_remainder <= 0;
            counter <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // IDLE state: Wait for start signal
                    if (start && valid_in) begin
                        state <= INIT;
                        valid_out <= 0;
                        done <= 0;
                    end
                end

                INIT: begin
                    // INIT state: Initialize registers
                    reg_dividend <= dividend;
                    reg_divisor <= divisor;
                    partial_remainder <= 0;
                    counter <= WIDTH;
                    state <= DIVIDE;
                end

                DIVIDE: begin
                    // DIVIDE state: Perform division over multiple cycles
                    partial_remainder <= {partial_remainder[WIDTH-1:0], reg_dividend[WIDTH-1]};
                    reg_dividend <= {reg_dividend[WIDTH-2:0], 1'b0};
                    
                    if (partial_remainder >= shifted_divisor) begin
                        // Subtract if partial_remainder is greater or equal to divisor
                        partial_remainder <= partial_remainder - shifted_divisor;
                        quotient <= {quotient[WIDTH-2:0], 1'b1};
                    end else begin
                        quotient <= {quotient[WIDTH-2:0], 1'b0};
                    end

                    counter <= counter - 1;
                    if (counter == 0) begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // DONE state: Finalize results
                    remainder <= partial_remainder[WIDTH-1:0];
                    valid_out <= 1;
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule