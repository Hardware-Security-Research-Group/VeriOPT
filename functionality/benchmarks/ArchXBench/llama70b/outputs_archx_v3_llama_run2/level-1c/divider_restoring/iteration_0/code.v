// Restoring Divider Module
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

// Step 1: Define the module and its parameters
// (already done in the module definition)

// Step 2: Design the Finite State Machine (FSM) controller
// Define the states of the FSM
enum logic [1:0] {
    IDLE,
    DIVIDE,
    DONE
} state, next_state;

// Step 2: Transition from IDLE to DIVIDE when start is high
// Define the state transitions
always_comb begin
    case (state)
        IDLE: begin
            // Step 2: Transition from IDLE to DIVIDE when start is high
            if (start) next_state = DIVIDE;
            else next_state = IDLE;
        end
        DIVIDE: begin
            // Step 2: Transition from DIVIDE to DONE after WIDTH cycles
            if (counter_reg == WIDTH - 1) next_state = DONE;
            else next_state = DIVIDE;
        end
        DONE: begin
            // Step 2: Transition from DONE to IDLE when done is high
            if (done) next_state = IDLE;
            else next_state = DONE;
        end
        default: next_state = IDLE;
    endcase
end

// Step 3: Design the datapath
// Define the internal registers
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] counter_reg;

// Step 4: Implement the datapath operations
// Define the datapath signals
wire [WIDTH-1:0] shifted_remainder;
wire [WIDTH-1:0] subtracted_remainder;
wire [WIDTH-1:0] next_quotient;
wire [WIDTH-1:0] next_remainder;

// Step 4: Shift the remainder and bring down the next bit of the dividend
assign shifted_remainder = {remainder_reg[WIDTH-2:0], dividend[WIDTH-1]};
// Step 4: Subtract the divisor from the remainder
assign subtracted_remainder = shifted_remainder - divisor;

// Step 4: Implement the conditional subtraction
always_comb begin
    if (subtracted_remainder < 0) begin
        next_quotient = quotient_reg;
        next_remainder = shifted_remainder;
    end else begin
        next_quotient = quotient_reg + 1;
        next_remainder = subtracted_remainder;
    end
end

// Step 5: Implement the FSM controller
// Define the FSM controller signals
reg start_pulse;
reg done_pulse;

// Step 5: Generate the start and done pulses
always @(posedge clk) begin
    if (rst) begin
        start_pulse <= 0;
        done_pulse <= 0;
    end else begin
        if (state == IDLE && start) start_pulse <= 1;
        else if (state == DONE) done_pulse <= 1;
        else begin
            start_pulse <= 0;
            done_pulse <= 0;
        end
    end
end

// Step 6: Connect the datapath and FSM controller
// Define the datapath and FSM controller connections
always @(posedge clk) begin
    if (rst) begin
        // Step 6: Reset the state, remainder, quotient, and counter
        state <= IDLE;
        remainder_reg <= 0;
        quotient_reg <= 0;
        counter_reg <= 0;
    end else begin
        state <= next_state;
        if (state == DIVIDE) begin
            // Step 6: Update the remainder, quotient, and counter
            remainder_reg <= next_remainder;
            quotient_reg <= next_quotient;
            counter_reg <= counter_reg + 1;
        end else if (state == DONE) begin
            // Step 6: Reset the remainder, quotient, and counter
            remainder_reg <= 0;
            quotient_reg <= 0;
            counter_reg <= 0;
        end
    end
end

// Step 7: Add input and output logic
// Define the input and output signals
assign quotient = quotient_reg;
assign remainder = remainder_reg;
assign valid_out = (state == DONE);
assign done = done_pulse;

// Step 8: Test and verify the design
// (Note: This step is not implemented here, as it requires a testbench)

// Step 8: Check for division by zero
always @(posedge clk) begin
    if (rst) begin
        // Step 8: Reset the error signal
        error <= 0;
    end else begin
        if (divisor == 0) begin
            // Step 8: Set the error signal if divisor is zero
            error <= 1;
        end else begin
            error <= 0;
        end
    end
end

reg error;
assign valid_out = (state == DONE && !error);

endmodule