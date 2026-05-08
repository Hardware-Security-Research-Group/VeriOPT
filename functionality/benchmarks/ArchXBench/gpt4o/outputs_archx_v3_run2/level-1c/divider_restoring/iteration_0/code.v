`timescale 1ns/1ns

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

    // FSM State Declarations
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        CALCULATE = 2'b10,
        DONE = 2'b11
    } state_t;
    
    // Registers and Wires
    reg [WIDTH-1:0] quotient_reg;
    reg [WIDTH-1:0] partial_remainder;
    reg [WIDTH-1:0] divisor_reg;
    reg [4:0] count; // To count up to WIDTH
    state_t state, next_state;

    // Step 3: FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Step 3: FSM State Transitions and Actions
    always @(*) begin
        // Default assignments
        next_state = state;
        valid_out = 1'b0;
        done = 1'b0;
        
        case (state)
            IDLE: begin
                if (start && valid_in) begin
                    next_state = LOAD;
                end
            end

            LOAD: begin
                next_state = CALCULATE;
            end

            CALCULATE: begin
                if (count == 0) begin
                    next_state = DONE;
                end
            end

            DONE: begin
                valid_out = 1'b1;
                done = 1'b1;
                next_state = IDLE;
            end
        endcase
    end

    // Step 2: Register Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            quotient_reg <= 0;
            partial_remainder <= 0;
            divisor_reg <= 0;
            count <= 0;
        end else begin
            case (state)
                LOAD: begin
                    partial_remainder <= dividend;
                    divisor_reg <= divisor;
                    quotient_reg <= 0;
                    count <= WIDTH;
                end
                
                CALCULATE: begin
                    // Shift left and bring down next bit
                    partial_remainder = {partial_remainder[WIDTH-2:0], partial_remainder[WIDTH-1]};
                    partial_remainder = partial_remainder - divisor_reg;
                    
                    if (partial_remainder[WIDTH-1] == 1'b1) begin
                        // Restore
                        partial_remainder = partial_remainder + divisor_reg;
                        quotient_reg = {quotient_reg[WIDTH-2:0], 1'b0};
                    end else begin
                        quotient_reg = {quotient_reg[WIDTH-2:0], 1'b1};
                    end
                    count <= count - 1;
                end

                DONE: begin
                    quotient <= quotient_reg;
                    remainder <= partial_remainder;
                end
            endcase
        end
    end

endmodule