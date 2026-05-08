// Step 1: Define the parameters and signals
module restoring_div #(
    parameter WIDTH = 16
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] dividend,
    input [WIDTH-1:0] divisor,
    // Fix: Declare quotient, remainder, valid_out, and done as reg instead of wire
    output reg [WIDTH-1:0] quotient,
    output reg [WIDTH-1:0] remainder,
    output reg valid_out,
    output reg done
);

// Step 2: Design the Finite State Machine (FSM) controller
reg [1:0] state; // IDLE, DIVIDE, DONE

// Step 3: Design the datapath
reg [WIDTH-1:0] remainder_reg; // Register to store the partial remainder
reg [WIDTH-1:0] quotient_reg; // Register to store the quotient
reg [WIDTH-1:0] counter_reg; // Register to keep track of the iteration count
// Fix: Declare temp_remainder as reg instead of wire
reg [WIDTH-1:0] temp_remainder; // Temporary register to store the result of the subtraction

// Step 4: Implement the datapath operations
// Implement the left shift operation and subtraction operation
// Check for division by zero
// Check for WIDTH parameter being a positive integer
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize registers
        state <= 2'b00; // IDLE
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
        temp_remainder <= 0;
        // Initialize output registers
        quotient <= 0;
        remainder <= 0;
        valid_out <= 0;
        done <= 0;
    end else if (WIDTH > 0) begin // Check for WIDTH parameter being a positive integer
        case (state)
            2'b00: begin // IDLE
                // Step 5: Implement the FSM controller
                // Check if the start signal is high and the divisor is not zero
                if (start && divisor != 0) begin
                    state <= 2'b01; // DIVIDE
                end else if (start && divisor == 0) begin
                    // Handle division by zero error
                    state <= 2'b00; // IDLE
                end else begin
                    state <= 2'b00; // IDLE
                end
            end
            2'b01: begin // DIVIDE
                // Step 6: Implement the datapath operations
                // Left shift the partial remainder and bring down the next bit of the dividend
                temp_remainder <= {remainder_reg[WIDTH-2:0], dividend[WIDTH-1]};
                // Subtract the divisor from the partial remainder
                if (temp_remainder >= divisor) begin
                    remainder_reg <= temp_remainder - divisor;
                    quotient_reg <= quotient_reg + (1 << counter_reg);
                end else begin
                    remainder_reg <= temp_remainder;
                end
                // Increment counter
                counter_reg <= counter_reg + 1;
                // Check if the iteration count has reached the width of the dividend
                if (counter_reg == WIDTH) begin
                    state <= 2'b10; // DONE
                end
            end
            2'b10: begin // DONE
                // Output results
                quotient <= quotient_reg;
                remainder <= remainder_reg;
                valid_out <= 1; // Set valid_out to 1
                done <= 1; // Set done to 1
                state <= 2'b00; // IDLE
            end
            default: begin
                state <= 2'b00; // IDLE
            end
        endcase
    end else begin
        // Handle invalid WIDTH parameter
        state <= 2'b00; // IDLE
    end
end

endmodule