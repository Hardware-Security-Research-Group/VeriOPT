// Step 1: Define the module and its parameters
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

// Step 2: Design the finite state machine (FSM) controller
reg [1:0] state; // idle, start, multiply, done
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Initialize the state to idle
        state <= 2'b00;
        busy <= 1'b0;
        done <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        case (state)
            2'b00: begin // idle
                if (start) begin
                    // Step 4: Transition to start state
                    state <= 2'b01;
                    busy <= 1'b1;
                end
            end
            2'b01: begin // start
                // Step 5: Transition to multiply state
                state <= 2'b10;
            end
            2'b10: begin // multiply
                if (valid_in) begin
                    // Step 6: Perform multiplication
                    result <= result + (A * B);
                    if (result == (A * B)) begin
                        // Step 7: Transition to done state
                        state <= 2'b11;
                        done <= 1'b1;
                        valid_out <= 1'b1;
                    end
                end
            end
            2'b11: begin // done
                // Step 8: Reset the state to idle
                state <= 2'b00;
                busy <= 1'b0;
                done <= 1'b0;
                valid_out <= 1'b0;
            end
        endcase
    end
end

// Step 9: Implement the parallel shift-and-add logic
reg [WIDTH-1:0] accumulator;
reg [WIDTH-1:0] multiplier;
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 10: Perform parallel shift-and-add operation
        accumulator <= accumulator + (multiplier << PARALLEL_OPS);
        multiplier <= multiplier >> PARALLEL_OPS;
    end
end

// Step 11: Handle signed and unsigned multiplication
reg [WIDTH-1:0] signed_A;
reg [WIDTH-1:0] signed_B;
always @(posedge clk) begin
    if (signed_mode) begin
        // Step 12: Perform sign extension for signed multiplication
        signed_A <= { {WIDTH-1{A[WIDTH-1]}}, A };
        signed_B <= { {WIDTH-1{B[WIDTH-1]}}, B };
    end else begin
        // Step 13: Perform unsigned multiplication
        signed_A <= A;
        signed_B <= B;
    end
end

// Step 14: Implement the result output and valid signals
always @(posedge clk) begin
    if (state == 2'b11) begin
        // Step 15: Output the result and valid signals
        result <= accumulator;
        valid_out <= 1'b1;
    end
end

// Step 16: Implement the busy signal
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 17: Set the busy signal
        busy <= 1'b1;
    end else if (state == 2'b11) begin
        // Step 18: Reset the busy signal
        busy <= 1'b0;
    end
end

endmodule