// Step 1: Define the Module and Parameters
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

// Step 2: Declare Internal Registers and Signals
reg [WIDTH-1:0] partial_remainder;
reg [WIDTH-1:0] subtractor_output;
reg restore_signal;
reg [WIDTH-1:0] counter;
reg [1:0] state;
reg [1:0] next_state;

// Define the states of the FSM
parameter IDLE = 2'b00;
parameter DIVIDE = 2'b01;
parameter DONE = 2'b10;

// Step 4: Implement the Datapath Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
        next_state <= IDLE;
        remainder <= 0;
        quotient <= 0;
        partial_remainder <= 0;
        subtractor_output <= 0;
        restore_signal <= 0;
        counter <= 0;
        valid_out <= 0;
        done <= 0; // Fix: reset the done signal when rst is high
    end else begin
        case (state)
            IDLE: begin
                if (start && valid_in) begin
                    // Fix: specify the width of the operands in the concatenation operation
                    // We are shifting the dividend to the left by one bit to prepare for the division
                    partial_remainder <= {1'b0, dividend[WIDTH-1:1]}; // Fix: specify the width of the operands in the concatenation operation
                    quotient <= 0;
                    counter <= 0;
                    next_state <= DIVIDE;
                end else begin
                    next_state <= IDLE;
                end
            end

            DIVIDE: begin
                if (divisor == 0) begin
                    // Fix: handle the case when the divisor is zero
                    next_state <= IDLE;
                end else begin
                    subtractor_output <= partial_remainder - divisor;

                    if (subtractor_output[WIDTH-1] == 1) begin
                        restore_signal <= 1;
                        partial_remainder <= partial_remainder;
                        quotient <= {quotient[WIDTH-2:0], 1'b0}; // Fix: specify the width of the operands in the concatenation operation
                    end else begin
                        restore_signal <= 0;
                        partial_remainder <= subtractor_output;
                        quotient <= {quotient[WIDTH-2:0], 1'b1}; // Fix: specify the width of the operands in the concatenation operation
                    end

                    // Fix: shift the partial remainder to the left by one bit and bring down the next bit of the dividend
                    partial_remainder <= {partial_remainder[WIDTH-2:0], dividend[counter]};

                    counter <= counter + 1;

                    if (counter == WIDTH-1) begin
                        next_state <= DONE;
                    end else begin
                        next_state <= DIVIDE;
                    end
                end
            end

            DONE: begin
                remainder <= partial_remainder;
                valid_out <= 1;
                done <= 1;
                next_state <= IDLE;
            end
        endcase

        state <= next_state;

        if (next_state == IDLE) begin
            valid_out <= 0;
            done <= 0; // Fix: reset the done signal when next_state is IDLE
        end
    end
end

endmodule