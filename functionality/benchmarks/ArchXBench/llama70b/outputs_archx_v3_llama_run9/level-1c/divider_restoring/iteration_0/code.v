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
reg [1:0] state; // 0: IDLE, 1: DIVIDE, 2: DONE
reg [WIDTH-1:0] counter;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= 0; // IDLE state
        counter <= 0;
    end else begin
        case (state)
            0: begin // IDLE state
                if (start) begin
                    state <= 1; // Transition to DIVIDE state
                    counter <= 0;
                end
            end
            1: begin // DIVIDE state
                if (counter == WIDTH - 1) begin
                    state <= 2; // Transition to DONE state
                end else begin
                    counter <= counter + 1;
                end
            end
            2: begin // DONE state
                state <= 2; // Stay in DONE state
            end
        endcase
    end
end

// Step 3: Design the datapath
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] dividend_reg;
reg [WIDTH-1:0] divisor_reg;

always @(posedge clk) begin
    if (state == 1) begin // DIVIDE state
        // Left shift the partial remainder and bring down the next bit of the dividend
        remainder_reg <= {remainder_reg[WIDTH-2:0], dividend_reg[WIDTH-1]};

        // Subtract the divisor from the partial remainder
        if (remainder_reg >= divisor_reg) begin
            remainder_reg <= remainder_reg - divisor_reg;
            quotient_reg[WIDTH-1-counter] <= 1;
        end else begin
            quotient_reg[WIDTH-1-counter] <= 0;
        end
    end
end

// Step 4: Implement the datapath operations
assign divisor_reg = divisor;
assign dividend_reg = dividend;

// Step 5: Connect the datapath to the FSM controller
assign quotient = quotient_reg;
assign remainder = remainder_reg;

// Step 6: Add the input and output logic
assign valid_out = (state == 2); // Output valid when in DONE state
assign done = (state == 2); // Division complete when in DONE state

// Step 7: Add the reset logic
always @(posedge rst) begin
    remainder_reg <= 0;
    quotient_reg <= 0;
    dividend_reg <= 0;
    divisor_reg <= 0;
end

endmodule