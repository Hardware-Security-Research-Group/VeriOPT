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
    output [WIDTH-1:0] quotient,
    output [WIDTH-1:0] remainder,
    output valid_out,
    output done
);

// Step 2: Declare Internal Registers and Wires
reg [WIDTH-1:0] remainder_reg; // to store the partial remainder
reg [WIDTH-1:0] quotient_reg;  // to store the quotient
reg [WIDTH-1:0] counter_reg;   // to keep track of the iteration count
reg [WIDTH-1:0] shifted_remainder; // to store the left-shifted partial remainder
reg [WIDTH-1:0] subtracted_value; // to store the result of subtracting the divisor from the partial remainder
reg [1:0] state; // to store the current state of the FSM

// Step 3: Implement the Finite State Machine (FSM) Controller
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 7: Implement the Reset Logic
        state <= 0; // reset to IDLE state
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
    end else begin
        case (state)
            0: begin // IDLE state
                if (start) begin
                    // Step 4: Implement the Datapath
                    remainder_reg <= dividend;
                    quotient_reg <= 0;
                    counter_reg <= 0;
                    state <= 1; // transition to DIVIDE state
                end
            end
            1: begin // DIVIDE state
                // Step 5: Implement the Counter and Iteration Logic
                if (counter_reg < WIDTH) begin
                    // Step 4: Implement the Datapath
                    shifted_remainder <= {remainder_reg[WIDTH-2:0], 1'b0}; // left shift the partial remainder
                    subtracted_value <= shifted_remainder - divisor; // subtract the divisor from the partial remainder
                    if (subtracted_value[WIDTH-1] == 0) begin // if the result is non-negative
                        remainder_reg <= subtracted_value; // update the remainder
                        quotient_reg <= quotient_reg + (1 << counter_reg); // update the quotient
                    end else begin
                        remainder_reg <= shifted_remainder; // restore the previous remainder
                    end
                    counter_reg <= counter_reg + 1; // increment the counter
                end else begin
                    state <= 2; // transition to DONE state
                end
            end
            2: begin // DONE state
                // Step 6: Implement the Output Logic
                quotient <= quotient_reg;
                remainder <= remainder_reg;
                valid_out <= 1'b1;
                done <= 1'b1;
            end
        endcase
    end
end

// Step 6: Implement the Output Logic
always @(posedge clk) begin
    if (state == 2) begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end
end

endmodule