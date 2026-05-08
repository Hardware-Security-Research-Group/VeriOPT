// Step 1: Define the module and its parameters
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

// Step 2: Design the Finite State Machine (FSM) controller
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the state to idle
        state <= 2'b00;
    end else begin
        // Step 2: Implement the FSM state transitions
        case (state)
            2'b00: // idle
                if (start) state <= 2'b01; // start
                else state <= 2'b00;
            2'b01: // start
                if (valid_in) state <= 2'b10; // divide
                else state <= 2'b01;
            2'b10: // divide
                if (counter_reg == WIDTH || divisor == 0) state <= 2'b11; // done
                else state <= 2'b10;
            2'b11: // done
                state <= 2'b00; // idle
        endcase
    end
end

// Step 3: Implement the datapath
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] counter_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the registers
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
    end else if (state == 2'b10) begin
        // Check for division by zero
        if (divisor == 0) begin
            // Handle division by zero error
            // Fix 1: Set quotient and remainder to 0
            quotient_reg <= 0;
            remainder_reg <= 0;
        end else begin
            // Step 3: Implement the arithmetic shift and subtraction
            if (counter_reg == 0) begin
                remainder_reg <= dividend;
            end else begin
                remainder_reg <= {remainder_reg[WIDTH-2:0], 1'b0};
            end
            if (remainder_reg >= divisor) begin
                remainder_reg <= remainder_reg - divisor;
                quotient_reg <= quotient_reg + 1;
            end else begin
                // Step 3: Implement the restoration logic
                remainder_reg <= remainder_reg;
            end
            counter_reg <= counter_reg + 1;
        end
    end
end

// Step 4: Implement the division algorithm
// Already implemented in Step 3

// Step 5: Implement the output logic
assign quotient = quotient_reg;
assign remainder = remainder_reg;
assign valid_out = (state == 2'b11);
assign done = (state == 2'b11);

// Step 6: Add the reset and start logic
// Already implemented in Step 2

// Step 7: Implement the valid_in and valid_out logic
// Already implemented in Step 5

// Fix 2: Check for division by zero and set done signal
always @(posedge clk) begin
    if (divisor == 0 && state == 2'b10) begin
        state <= 2'b11; // Set done signal
    end
end

endmodule