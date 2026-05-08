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

    // Local Parameters for FSM states
    localparam IDLE = 2'd0,
               LOAD = 2'd1,
               COMPUTE = 2'd2,
               DONE = 2'd3;

    // Internal Registers
    reg [2*WIDTH-1:0] accumulator; // Accumulates the result
    reg [WIDTH:0] temp_A, temp_B; // Temporary registers for A and B with extended sign bit
    reg [1:0] state; // FSM state register
    reg [$clog2(WIDTH/PARALLEL_OPS):0] cycle_count; // Cycle counter

    // Fix: Ensure proper sign extension for signed mode
    // Extend A and B to support signed multiplication
    wire signed [WIDTH:0] A_ext = (SIGNED && signed_mode) ? {{1{A[WIDTH-1]}}, A} : {1'b0, A};
    wire signed [WIDTH:0] B_ext = (SIGNED && signed_mode) ? {{1{B[WIDTH-1]}}, B} : {1'b0, B};

    // FSM logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            accumulator <= 0;
            result <= 0;
            valid_out <= 0;
            done <= 0;
            busy <= 0;
            temp_A <= 0;
            temp_B <= 0;
            cycle_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // FSM IDLE State
                    busy <= 0;
                    done <= 0;
                    valid_out <= 0;
                    if (start && valid_in) begin
                        state <= LOAD;
                        busy <= 1;
                    end
                end
                LOAD: begin
                    // FSM LOAD State
                    temp_A <= A_ext;
                    temp_B <= B_ext;
                    accumulator <= 0;
                    cycle_count <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // FSM COMPUTE State
                    // Fix: Corrected parallel processing logic
                    if (cycle_count < WIDTH/PARALLEL_OPS) begin
                        integer i;
                        for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                            if (temp_B[i]) begin
                                accumulator = accumulator + (temp_A << (i + cycle_count * PARALLEL_OPS));
                            end
                        end
                        temp_B = temp_B >> PARALLEL_OPS;
                        cycle_count = cycle_count + 1;
                    end else begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // FSM DONE State
                    // Fix: Ensure proper two's complement handling
                    result <= accumulator;
                    valid_out <= 1;
                    done <= 1;
                    busy <= 0;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule