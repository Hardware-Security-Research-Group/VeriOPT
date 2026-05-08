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
                if (~start) begin
                    state <= 2'b10;
                end
            end
            2'b10: begin // multiply
                if (valid_in) begin
                    // Step 6: Perform multiplication
                    // Fix: Update the state transition to done state
                    if (result == (A * B)) begin
                        state <= 2'b11;
                        done <= 1'b1;
                        valid_out <= 1'b1;
                    end
                end
            end
            2'b11: begin // done
                // Step 7: Reset the state to idle
                state <= 2'b00;
                busy <= 1'b0;
                done <= 1'b0;
                valid_out <= 1'b0;
            end
        endcase
    end
end

// Step 8: Implement the parallel shift-and-add logic
reg [WIDTH-1:0] accumulator;
reg [WIDTH-1:0] multiplier;
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 9: Perform parallel shift-and-add operation
        // Fix: Update the accumulator and multiplier correctly
        if (signed_mode) begin
            accumulator <= accumulator + ($signed(multiplier) << PARALLEL_OPS);
        end else begin
            accumulator <= accumulator + (multiplier << PARALLEL_OPS);
        end
        multiplier <= multiplier >> PARALLEL_OPS;
    end
end

// Step 10: Handle signed and unsigned multiplication
reg [WIDTH-1:0] signed_A;
reg [WIDTH-1:0] signed_B;
always @(posedge clk) begin
    if (signed_mode) begin
        // Step 11: Perform sign extension for signed multiplication
        // Fix: Update the signed_A and signed_B correctly
        signed_A <= { {WIDTH-1{A[WIDTH-1]}}, A };
        signed_B <= { {WIDTH-1{B[WIDTH-1]}}, B };
    end else begin
        // Step 12: Perform unsigned multiplication
        // Fix: Update the signed_A and signed_B correctly
        signed_A <= A;
        signed_B <= B;
    end
end

// Step 13: Implement the result output and valid signals
always @(posedge clk) begin
    if (state == 2'b11) begin
        // Step 14: Output the result and valid signals
        // Fix: Update the result and valid_out correctly
        if (signed_mode) begin
            result <= $signed(signed_A) * $signed(signed_B);
        end else begin
            result <= signed_A * signed_B;
        end
        valid_out <= 1'b1;
    end
end

// Step 15: Implement the busy signal
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 16: Set the busy signal
        busy <= 1'b1;
    end else if (state == 2'b11) begin
        // Step 17: Reset the busy signal
        busy <= 1'b0;
    end
end

// Step 18: Fix the multiplication logic
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 19: Perform multiplication
        // Fix: Update the result correctly
        if (signed_mode) begin
            result <= $signed(signed_A) * $signed(signed_B);
        end else begin
            result <= signed_A * signed_B;
        end
    end
end

// Step 20: Add a timeout mechanism
reg [WIDTH-1:0] timeout_counter;
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 21: Increment the timeout counter
        timeout_counter <= timeout_counter + 1;
        if (timeout_counter == WIDTH) begin
            // Step 22: Reset the state to idle on timeout
            state <= 2'b00;
            busy <= 1'b0;
            done <= 1'b0;
            valid_out <= 1'b0;
            timeout_counter <= 0; // Reset the timeout counter
        end
    end else begin
        // Step 23: Reset the timeout counter
        timeout_counter <= 0;
    end
end

endmodule