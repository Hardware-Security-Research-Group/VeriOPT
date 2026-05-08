module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 1,
    parameter SIGNED = 1
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input signed_mode,
    output reg [2*WIDTH-1:0] result,
    output reg valid_out,
    output reg done,
    output reg busy
);

    // State Definitions
    localparam IDLE = 2'd0;
    localparam LOAD = 2'd1;
    localparam COMPUTE = 2'd2;
    localparam DONE = 2'd3;
    
    // Registers and Wires
    reg [1:0] state;
    reg [2*WIDTH-1:0] A_reg, B_reg;
    reg [2*WIDTH-1:0] accumulator;
    reg [$clog2(WIDTH/PARALLEL_OPS):0] count;

    // Fix: Proper sign extension and full-width handling
    wire [2*WIDTH-1:0] A_ext = (signed_mode && SIGNED) ? {{WIDTH{A[WIDTH-1]}}, A} : {{WIDTH{1'b0}}, A};
    wire [2*WIDTH-1:0] B_ext = (signed_mode && SIGNED) ? {{WIDTH{B[WIDTH-1]}}, B} : {{WIDTH{1'b0}}, B};

    // Fix: Correct FSM and Signal Control
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            A_reg <= 0;
            B_reg <= 0;
            accumulator <= 0;
            count <= 0;
            busy <= 0;
            done <= 0;
            valid_out <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start && valid_in) begin
                        state <= LOAD;
                        busy <= 1;
                        done <= 0; // Ensure done is cleared
                    end
                end
                LOAD: begin
                    A_reg <= A_ext;
                    B_reg <= B_ext;
                    accumulator <= 0;
                    count <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Fix: Proper Parallel Shift-Add Logic
                    integer i;
                    reg [2*WIDTH-1:0] partial_sum = 0;
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (B_reg[i]) begin
                            partial_sum = partial_sum + (A_reg << i);
                        end
                    end
                    accumulator = accumulator + partial_sum; // Correct alignment
                    B_reg = B_reg >> PARALLEL_OPS;
                    count = count + 1;
                    if (count == (WIDTH / PARALLEL_OPS)) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    result <= accumulator;
                    done <= 1;
                    valid_out <= 1;
                    state <= IDLE;
                    busy <= 0;
                end
            endcase
        end
    end

endmodule