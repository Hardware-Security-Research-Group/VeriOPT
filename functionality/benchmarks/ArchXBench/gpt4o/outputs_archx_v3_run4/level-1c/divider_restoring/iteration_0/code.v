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

// State Machine States
localparam IDLE = 2'b00;
localparam LOAD = 2'b01;
localparam COMPUTE = 2'b10;
localparam DONE = 2'b11;

// Registers for storing state, quotient, remainder, and other necessary values
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH:0] partial_remainder;
reg [WIDTH-1:0] divisor_reg;
reg [4:0] counter;  // Counter for N cycles
reg [1:0] state;

// Wires for intermediate operations
wire [WIDTH:0] shifted_remainder;
wire [WIDTH:0] subtraction_result;

// Shift the partial remainder left and bring down the next dividend bit
assign shifted_remainder = {partial_remainder[WIDTH-1:0], dividend[WIDTH-1]};

// Subtract divisor from shifted remainder
assign subtraction_result = shifted_remainder - {1'b0, divisor_reg};

// State Machine
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all registers
        state <= IDLE;
        quotient_reg <= 0;
        remainder_reg <= 0;
        partial_remainder <= 0;
        divisor_reg <= 0;
        counter <= 0;
        valid_out <= 0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Wait for start signal
                valid_out <= 0;
                done <= 0;
                if (start && valid_in) begin
                    state <= LOAD;
                end
            end

            LOAD: begin
                // Load initial values
                quotient_reg <= 0;
                partial_remainder <= {1'b0, dividend};
                divisor_reg <= divisor;
                counter <= WIDTH;
                state <= COMPUTE;
            end

            COMPUTE: begin
                // Perform division operations
                if (counter > 0) begin
                    partial_remainder <= shifted_remainder;
                    if (subtraction_result[WIDTH]) begin
                        // Negative result, restore
                        partial_remainder <= shifted_remainder;
                        quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b0};
                    end else begin
                        // Positive result, keep the subtraction
                        partial_remainder <= subtraction_result;
                        quotient_reg <= {quotient_reg[WIDTH-2:0], 1'b1};
                    end
                    counter <= counter - 1;
                end else begin
                    // Transition to DONE when counter reaches 0
                    state <= DONE;
                end
            end

            DONE: begin
                // Set outputs and wait for next start signal
                quotient <= quotient_reg;
                remainder <= partial_remainder[WIDTH-1:0];
                valid_out <= 1;
                done <= 1;
                if (!start) begin
                    state <= IDLE;
                end
            end
        endcase
    end
end

endmodule