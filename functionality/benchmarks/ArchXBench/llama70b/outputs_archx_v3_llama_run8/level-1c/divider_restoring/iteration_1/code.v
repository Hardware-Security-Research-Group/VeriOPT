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
    output reg [WIDTH-1:0] quotient, // Changed from wire to output reg
    output reg [WIDTH-1:0] remainder, // Changed from wire to output reg
    output reg valid_out, // Changed from wire to output reg
    output reg done // Changed from wire to output reg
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
        valid_out <= 0; // Reset valid_out // Fix: Reset valid_out to 0
        done <= 0; // Reset done // Fix: Reset done to 0
        quotient <= 0; // Reset quotient // Fix: Reset quotient to 0
        remainder <= 0; // Reset remainder // Fix: Reset remainder to 0
    end else begin
        case (state)
            0: begin // IDLE state
                if (start) begin
                    // Step 4: Implement the Datapath
                    // Fix: Input validation for dividend and divisor
                    if (divisor == 0) begin
                        // Handle division by zero
                        quotient_reg <= 0;
                        remainder_reg <= dividend;
                    end else begin
                        remainder_reg <= dividend;
                        quotient_reg <= 0;
                    end
                    counter_reg <= 0;
                    state <= 1; // transition to DIVIDE state
                    valid_out <= 0; // Reset valid_out // Fix: Reset valid_out to 0
                    done <= 0; // Reset done // Fix: Reset done to 0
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
                    valid_out <= 1; // Set valid_out // Fix: Set valid_out to 1 when division is complete
                    done <= 1; // Set done // Fix: Set done to 1 when division is complete
                end
            end
            2: begin // DONE state
                // Step 6: Implement the Output Logic
                // Fix: Assign quotient_reg to quotient and remainder_reg to remainder only when valid_out and done are asserted
                if (valid_out && done) begin
                    quotient <= quotient_reg; // Assign quotient_reg to quotient
                    remainder <= remainder_reg; // Assign remainder_reg to remainder
                end
            end
        endcase
    end
end

// Step 6: Implement the Output Logic
// No additional code needed as output logic is handled in the FSM

endmodule