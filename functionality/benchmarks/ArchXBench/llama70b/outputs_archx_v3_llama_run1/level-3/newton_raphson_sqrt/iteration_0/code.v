// Step 1: Define Parameters and Signals
module sqrt_newton_raphson_fixedpoint(
    input clk,
    input rst,
    input start,
    input [31:0] X,
    output reg [31:0] sqrt_result,
    output reg ready
);

parameter n = 32; // bit-width of the input number
parameter m = 16; // number of fractional bits

// Internal signals and registers
reg [n-1:0] X_reg;
reg [n-1:0] y_reg;
reg [n-1:0] y_next;
reg [7:0] iteration_count;

// Step 2: Implement Fixed-Point Arithmetic
// Function to perform fixed-point multiplication
function [n-1:0] fixed_point_mult;
    input [n-1:0] a, b;
    reg [n*2-1:0] temp;
    begin
        temp = a * b;
        fixed_point_mult = temp >> m;
    end
endfunction

// Function to perform fixed-point division
function [n-1:0] fixed_point_div;
    input [n-1:0] a, b;
    reg [n*2-1:0] temp;
    begin
        temp = a << m;
        fixed_point_div = temp / b;
    end
endfunction

// Step 3: Design the Finite State Machine (FSM)
reg [1:0] state; // 0: IDLE, 1: CALC, 2: DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0; // IDLE
        X_reg <= 0;
        y_reg <= 1; // initial guess for square root
        iteration_count <= 0;
        ready <= 0;
    end
    else begin
        case (state)
            0: begin // IDLE
                if (start) begin
                    state <= 1; // CALC
                    X_reg <= X;
                    iteration_count <= 0;
                end
            end
            1: begin // CALC
                if (iteration_count < 8'd10) begin // max iterations
                    iteration_count <= iteration_count + 1;
                    y_next = (y_reg + fixed_point_div(X_reg, y_reg)) >> 1;
                    y_reg <= y_next;
                end
                else begin
                    state <= 2; // DONE
                    sqrt_result <= y_reg;
                    ready <= 1;
                end
            end
            2: begin // DONE
                // do nothing, wait for reset
            end
        endcase
    end
end

endmodule