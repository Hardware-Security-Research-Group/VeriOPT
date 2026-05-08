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
                if (/* division complete */) state <= 2'b11; // done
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
reg [WIDTH-1:0] temp_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the registers
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
    end else if (state == 2'b10) begin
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
        if (counter_reg == WIDTH) begin
            counter_reg <= 0;
            state <= 2'b11;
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

endmodule

// Helper module for debugging
// module debug_module (
//     input [15:0] dividend,
//     input [15:0] divisor,
//     output [15:0] quotient,
//     output [15:0] remainder
// );

// endmodule