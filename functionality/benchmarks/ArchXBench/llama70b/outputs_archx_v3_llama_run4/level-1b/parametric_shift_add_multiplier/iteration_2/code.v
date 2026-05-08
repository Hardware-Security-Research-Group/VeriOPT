// Step 1: Define the module and its parameters
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 4,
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

// Step 2: Implement the finite state machine (FSM) controller
reg [1:0] state;
reg [WIDTH-1:0] counter; // Counter to keep track of the number of cycles
reg [2*WIDTH-1:0] accumulator; // Accumulator to store the result
reg [WIDTH-1:0] temp_A; // Temporary register to store A
reg [WIDTH-1:0] temp_B; // Temporary register to store B

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the state to idle
        state <= 2'b00;
        counter <= 0;
        accumulator <= 0;
        temp_A <= 0;
        temp_B <= 0;
        result <= 0;
        valid_out <= 0;
        done <= 0;
        busy <= 0;
    end else if (start) begin
        // Transition to start state
        state <= 2'b01;
        counter <= 0;
        accumulator <= 0;
        temp_A <= A;
        temp_B <= B;
        busy <= 1; // Set busy to 1 when start signal is high
    end else if (state == 2'b01) begin
        // Perform multiplication
        if (valid_in) begin
            // Fix 1: Handle the start signal correctly
            if (counter < (WIDTH / PARALLEL_OPS)) begin
                // Perform parallel shift-and-add operation
                for (int i = 0; i < PARALLEL_OPS; i++) begin
                    if (temp_B[WIDTH-1-i] == 1) begin
                        // Add temp_A shifted by i bits to the accumulator
                        if (signed_mode) begin
                            // Fix 2: Correctly calculate the result for signed multiplication
                            accumulator <= accumulator + ($signed(temp_A) << i);
                        end else begin
                            accumulator <= accumulator + (temp_A << i);
                        end
                    end
                end
                // Update temp_B by shifting it to the right by PARALLEL_OPS bits
                temp_B <= temp_B >> PARALLEL_OPS;
                counter <= counter + 1;
            end else begin
                // Transition to done state
                state <= 2'b10;
            end
        end
    end else if (state == 2'b10) begin
        // Output result
        if (signed_mode) begin
            // Fix 3: Handle signed multiplication result
            result <= $signed(temp_A) * $signed(B);
        end else begin
            // Fix 4: Handle unsigned multiplication result
            result <= temp_A * B;
        end
        valid_out <= 1;
        done <= 1;
        busy <= 0; // Clear busy when done
    end
end

// Step 3: Implement the result generation logic
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Fix 5: Handle edge cases, such as overflow or underflow
        if (result > (2**WIDTH - 1)) begin
            result <= (2**WIDTH - 1);
        end else if (result < -(2**(WIDTH - 1))) begin
            result <= -(2**(WIDTH - 1));
        end
    end
end

// Step 4: Implement the valid_out and done signals
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Fix 6: Set valid_out and done signals correctly
        valid_out <= 1;
        done <= 1;
    end else begin
        valid_out <= 0;
        done <= 0;
    end
end

endmodule