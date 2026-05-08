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
    output reg valid_out, // Fix: Declare valid_out as reg
    output reg done // Fix: Declare done as reg
);

// Step 2: Define the Finite State Machine (FSM) Controller
reg [1:0] state;
parameter IDLE = 2'b00;
parameter START = 2'b01;
parameter DIVIDE = 2'b10;
parameter DONE = 2'b11;

// Step 3: Define the Datapath
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] counter_reg;

// Step 4: Implement the Division Algorithm
reg [WIDTH-1:0] temp_remainder;
reg [WIDTH-1:0] temp_quotient;

// Step 5: Implement the Output Logic
assign quotient = quotient_reg;
assign remainder = remainder_reg;

// Step 6: Combine the FSM and Datapath
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 2: Reset the FSM
        state <= IDLE;
        // Step 3: Reset the Datapath
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
        valid_out <= 0; // Fix: Initialize valid_out
        done <= 0; // Fix: Initialize done
    end else begin
        case (state)
            IDLE: begin
                // Step 2: Transition to START when start is high
                if (start) begin
                    state <= START;
                end
                // Fix: Reset valid_out and done when state is IDLE
                valid_out <= 0; // Fix: Reset valid_out to 0
                done <= 0; // Fix: Reset done to 0
            end
            START: begin
                // Step 2: Transition to DIVIDE when valid_in is high
                if (valid_in) begin
                    state <= DIVIDE;
                    // Step 3: Initialize the Datapath
                    remainder_reg <= dividend;
                    quotient_reg <= 0;
                    counter_reg <= 0;
                end
            end
            DIVIDE: begin
                // Step 4: Implement the Division Algorithm
                temp_remainder <= {remainder_reg[WIDTH-2:0], 1'b0};
                if (temp_remainder >= divisor) begin
                    temp_quotient <= quotient_reg + 1;
                    temp_remainder <= temp_remainder - divisor;
                end else begin
                    temp_quotient <= quotient_reg;
                    temp_remainder <= temp_remainder;
                end
                // Step 3: Update the Datapath
                remainder_reg <= temp_remainder;
                quotient_reg <= temp_quotient;
                counter_reg <= counter_reg + 1;
                // Step 2: Transition to DONE when division is complete
                if (counter_reg == WIDTH - 1) begin
                    state <= DONE;
                    valid_out <= 1; // Fix: Set valid_out to 1 when done
                    done <= 1; // Fix: Set done to 1 when done
                end
            end
            DONE: begin
                // Fix: Stay in DONE state for one clock cycle
                valid_out <= 1; // Fix: Keep valid_out high
                done <= 1; // Fix: Keep done high
            end
        endcase
    end
end

// Fix: Reset state to IDLE after division is complete
always @(posedge clk) begin
    if (state == DONE) begin
        state <= IDLE; // Fix: Reset state to IDLE
        valid_out <= 0; // Fix: Reset valid_out to 0
        done <= 0; // Fix: Reset done to 0
    end
end

endmodule