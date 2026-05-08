// Define the module and its parameters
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

// Step 2: Define the internal registers and signals
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] dividend_reg;
reg [WIDTH-1:0] divisor_reg;
reg [WIDTH-1:0] partial_remainder;
reg [WIDTH-1:0] temp;
reg restore;
reg [3:0] counter;

// Step 3: Implement the Finite State Machine (FSM) controller
reg [1:0] state;
reg [1:0] next_state;

// Idle state
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'b00; // Step 3: Initialize the state to idle
    end else begin
        state <= next_state; // Step 3: Update the state
    end
end

// Step 3: Implement the state transitions
always @(*) begin
    case (state)
        2'b00: begin // Idle state
            if (start) begin
                next_state <= 2'b01; // Step 3: Transition to start state
            end else begin
                next_state <= 2'b00; // Step 3: Stay in idle state
            end
        end
        2'b01: begin // Start state
            if (valid_in) begin
                next_state <= 2'b10; // Step 3: Transition to divide state
            end else begin
                next_state <= 2'b01; // Step 3: Stay in start state
            end
        end
        2'b10: begin // Divide state
            if (counter == WIDTH) begin
                next_state <= 2'b11; // Step 3: Transition to done state
            end else begin
                next_state <= 2'b10; // Step 3: Stay in divide state
            end
        end
        2'b11: begin // Done state
            next_state <= 2'b00; // Step 3: Transition to idle state
        end
    endcase
end

// Step 4: Implement the datapath
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 4: Initialize the internal registers
        remainder_reg <= 0;
        quotient_reg <= 0;
        dividend_reg <= 0;
        divisor_reg <= 0;
        partial_remainder <= 0;
        restore <= 0;
        counter <= 0;
    end else if (state == 2'b01) begin
        // Step 4: Initialize the dividend and divisor
        dividend_reg <= dividend;
        divisor_reg <= divisor;
        remainder_reg <= 0;
        quotient_reg <= 0;
        partial_remainder <= 0;
        restore <= 0;
        counter <= 0;
    end else if (state == 2'b10) begin
        // Step 4: Left shift the partial remainder
        partial_remainder <= {dividend_reg[WIDTH-1], remainder_reg[WIDTH-2:0]};
        
        // Step 4: Subtract the divisor from the partial remainder
        temp <= partial_remainder - divisor_reg;
        
        // Step 4: Check if the result is negative
        if (temp[WIDTH-1] == 1) begin
            // Step 4: Restore the previous value
            remainder_reg <= partial_remainder;
            quotient_reg <= quotient_reg;
            restore <= 1;
        end else begin
            // Step 4: Update the quotient and remainder
            remainder_reg <= temp;
            quotient_reg <= quotient_reg + 1;
            restore <= 0;
        end
        
        // Step 4: Increment the counter
        counter <= counter + 1;
    end else if (state == 2'b11) begin
        // Step 4: Update the output signals
        quotient <= quotient_reg;
        remainder <= remainder_reg;
        valid_out <= 1;
        done <= 1;
    end else begin
        // Step 4: Reset the output signals
        valid_out <= 0;
        done <= 0;
    end
end

// Step 5: Implement the counter and iteration logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        counter <= 0; // Step 5: Initialize the counter
    end else if (state == 2'b10) begin
        counter <= counter + 1; // Step 5: Increment the counter
    end else begin
        counter <= 0; // Step 5: Reset the counter
    end
end

// Step 6: Implement the output logic
assign quotient = quotient_reg;
assign remainder = remainder_reg;
assign valid_out = (state == 2'b11);
assign done = (state == 2'b11);

// Step 7: Implement the reset logic
always @(negedge rst) begin
    state <= 2'b00; // Step 7: Reset the state
    remainder_reg <= 0; // Step 7: Reset the remainder
    quotient_reg <= 0; // Step 7: Reset the quotient
    dividend_reg <= 0; // Step 7: Reset the dividend
    divisor_reg <= 0; // Step 7: Reset the divisor
    partial_remainder <= 0; // Step 7: Reset the partial remainder
    restore <= 0; // Step 7: Reset the restore flag
    counter <= 0; // Step 7: Reset the counter
end

endmodule